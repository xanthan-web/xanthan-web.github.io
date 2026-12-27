#!/usr/bin/env ruby
# frozen_string_literal: true

# Collection import for Xanthan sites
# -----------------------------------
# Reads a spreadsheet of objects (a Google Sheet, any CSV on the web, or a CSV
# file) and writes one page per row into the collection folder:
#
#   objects/<name>/index.md
#
# The facts in each page's front matter come from the sheet and are rewritten
# on every import. Everything a person writes on the page is theirs and is
# never touched: the body, and any front matter below the "Yours" line.
#
# A picture, sound file, video file or PDF that the sheet gives a web address
# for is downloaded into the object's folder, so the site holds its own copy
# and builds without the sheet or the address. A YouTube or Vimeo link is the
# exception: that video stays where it is.
#
#   ruby scripts/import-collection.rb                 # use collection_sheet from _config.yml
#   ruby scripts/import-collection.rb LINK-OR-FILE    # use this sheet or CSV instead
#   ruby scripts/import-collection.rb --preview       # report only, change nothing
#   ruby scripts/import-collection.rb --prune         # also remove pages whose rows are gone
#   ruby scripts/import-collection.rb --folder items  # a folder other than objects/
#
# This one file is shared by Xanthan core, the starters, and the sites made
# from them, and it runs on laptops and on GitHub's runners through
# .github/workflows/import-collection.yml. It uses nothing outside Ruby's
# standard library, and nothing newer than Ruby 2.6, which is what macOS ships.
#
# The guide for people is docs/reference/collection-from-a-spreadsheet.md.
# A column added here needs a row in that page's table.

require "csv"
require "date"
require "fileutils"
require "net/http"
require "openssl"
require "uri"
require "yaml"

module CollectionImport
  SHEET_MARK = "# From the collection sheet. Change these in the sheet: the next import rewrites them."
  YOURS_MARK = "# Yours. The import leaves everything from here down alone, and all your writing below."
  SHEET_MARK_START = "# From the collection sheet"
  YOURS_MARK_START = "# Yours."

  DATA_FILE = "collection.csv"
  IMAGE_TYPES = %w[jpg jpeg png gif webp avif svg].freeze
  # A value such as image/jpeg or application/pdf: the name of a kind of file.
  FILE_TYPE = %r{\A(image|audio|video|application|text|model|font)/[a-z0-9][a-z0-9.+-]*\z}i.freeze
  MAX_IMAGE_BYTES = 20 * 1024 * 1024
  # What the media player can show from a file. A .mov is left out on purpose:
  # it plays on the Mac it was made on and not in most other browsers.
  SOUND_TYPES = %w[mp3 m4a wav ogg oga].freeze
  VIDEO_TYPES = %w[mp4 m4v webm ogv].freeze
  MEDIA_TYPES = (SOUND_TYPES + VIDEO_TYPES + %w[pdf]).freeze
  # GitHub warns about a file over 50 MB and refuses one over 100 MB.
  MAX_MEDIA_BYTES = 50 * 1024 * 1024
  # A video that stays where it is and is shown through that service's player.
  HOSTED_VIDEO = %r{\Ahttps?://([a-z0-9-]+\.)*(youtube\.com|youtu\.be|youtube-nocookie\.com|vimeo\.com)/}i.freeze
  MAX_SHEET_BYTES = 20 * 1024 * 1024

  # Column headings people actually type, mapped to the field they mean.
  # Headings are compared in lower case with everything but letters and digits
  # turned into hyphens, so "Date Made", "date_made" and "date-made" all match.
  ALIASES = {
    "title"        => %w[title name object object-name object-title],
    "id"           => %w[id slug objectid object-id identifier page-name],
    "summary"      => %w[summary short-description caption blurb],
    "description"  => %w[description label label-text about],
    "category"     => %w[category type object-type kind classification],
    "object-date"  => %w[date object-date date-made date-created dates created],
    "year"         => %w[year sort-year sort-date],
    "maker"        => %w[maker artist creator made-by photographer],
    "placename"    => %w[place placename place-name place-made location origin where],
    "latitude"     => %w[latitude lat],
    "longitude"    => %w[longitude lng lon long],
    "geo"          => %w[geo coordinates coords latlng lat-lng latitude-longitude],
    "medium"       => %w[medium materials material format technique],
    "dimensions"   => %w[dimensions size measurements],
    "collection"   => %w[collection held-by repository institution museum],
    "accession"    => %w[accession accession-number accession-no call-number catalog-number catalogue-number object-number],
    "record-url"   => %w[link url record record-url source-url website more],
    "tags"         => %w[tags tag themes subjects subject keywords],
    "image"        => %w[image picture photo thumbnail image-file filename file image-url image-link],
    "alt-text"     => %w[alt-text alt image-alt image-description],
    "media"        => %w[media media-file media-link media-url recording audio sound video document pdf],
    "media-caption" => %w[media-caption recording-caption video-caption],
    "image-credit" => %w[image-credit credit credit-line rights image-rights],
    "author"       => %w[author entry-by written-by contributor],
    "position"     => %w[position order sort-order],
    "published"    => %w[published publish show public]
  }.freeze

  FIELD_FOR = ALIASES.each_with_object({}) { |(field, names), map| names.each { |n| map[n] = field } }.freeze

  # The order the sheet's facts are written in, so two imports of the same
  # sheet give the same file.
  WRITE_ORDER = %w[
    title summary description category object-date year maker placename geo
    medium dimensions collection accession record-url tags thumbnail alt-text
    image-credit media media-caption author position published facts
  ].freeze

  class Fatal < StandardError; end
  class TooLarge < Fatal; end

  # ---------------------------------------------------------------- text ----

  def self.normalize_heading(text)
    text.to_s.strip.downcase.gsub(/[^a-z0-9]+/, "-").gsub(/\A-+|-+\z/, "")
  end

  def self.clean(value)
    value.to_s.gsub(/\r\n?/, "\n").strip
  end

  # "Tête-à-tête, 1890!" becomes "tete-a-tete-1890". A title with no Latin
  # letters or digits at all gives an empty string; the caller names it by row.
  def self.slugify(text)
    plain = text.to_s.unicode_normalize(:nfd).gsub(/\p{Mn}/, "")
    plain.downcase.gsub(/['’]/, "").gsub(/[^a-z0-9]+/, "-").gsub(/\A-+|-+\z/, "")[0, 80].to_s.gsub(/-+\z/, "")
  end

  def self.split_list(text)
    separator = text =~ /[;|]/ ? /[;|]/ : /,/
    text.split(separator).map { |t| t.strip }.reject(&:empty?)
  end

  def self.tagify(text)
    text.strip.downcase.gsub(/\s+/, "-")
  end

  def self.split_on_semicolons(text)
    text.split(/\s*;\s*/).map(&:strip).reject(&:empty?)
  end

  # The label printed beside a fact from a column of the person's own. Their
  # heading is used as they typed it, except that one typed all in small
  # letters (source, date_acquired) is given a capital and its spaces back.
  def self.fact_label(heading)
    text = heading.strip
    return text unless text == text.downcase

    text = text.tr("_", " ").squeeze(" ")
    text[0, 1].upcase + text[1..-1].to_s
  end

  # The opening of a longer text, short enough for a tile: whole sentences up
  # to about sixty characters, or a cut at a word with an ellipsis.
  def self.opening(text)
    flat = text.gsub(/\s+/, " ").strip
    taken = +""
    flat.scan(/[^.!?]+[.!?]+(?:["'’”)]*)(?:\s+|\z)|[^.!?]+\z/) do |sentence|
      break if taken.length >= 60 || (taken.length + sentence.length) > 200

      taken << sentence
    end
    taken = taken.strip
    return taken unless taken.empty?

    flat[0, 180].sub(/\s+\S*\z/, "") + "…"
  end

  def self.falsy?(text)
    %w[no n false 0 hide hidden draft].include?(text.strip.downcase)
  end

  # A year to sort by, read out of a date written for people.
  #   "1210"                -> 1210        "ca. 1890-95"       -> 1890
  #   "607 AH / 1210 CE"    -> 1210        "300 BCE"           -> -300
  #   "1065 AH/1654–55 CE"  -> 1654        "300–250 BCE"       -> -300
  #   "4th-5th century CE"  -> 350         "2nd century BC"    -> -150
  # Returns nil when nothing in the text looks like a year.
  def self.sort_year(text)
    t = text.to_s.strip
    return nil if t.empty?
    return t.to_i if t =~ /\A-?\d{1,4}\z/

    bce = /(?:B\.?C\.?E?\.?)(?![a-z])/i
    ce  = /(?:C\.?E\.?|A\.?D\.?)(?![a-z])/i
    if t =~ /(\d+)(?:st|nd|rd|th)?(?:\s*[-–—]\s*\d+(?:st|nd|rd|th)?)?\s+centur(?:y|ies)\s*(#{bce.source})?/i
      century = Regexp.last_match(1).to_i
      return Regexp.last_match(2) ? -(century * 100 - 50) : (century - 1) * 100 + 50
    end
    # In a range the first number is the year: "1654–55 CE", "300–250 BCE".
    range = /(\d{1,4})(?:\s*[-–—\/]\s*\d{1,4})?/
    return -Regexp.last_match(1).to_i if t =~ /#{range.source}\s*#{bce.source}/i
    return Regexp.last_match(1).to_i  if t =~ /#{range.source}\s*#{ce.source}/i
    return Regexp.last_match(1).to_i  if t =~ /#{ce.source}\s*(\d{1,4})/i

    t.scan(/(?<![\d.])(\d{3,4})(?![\d.])(\s*A\.?H\.?(?![a-z]))?/i).each do |digits, hijri|
      return digits.to_i unless hijri
    end
    nil
  end

  # One coordinate from "38.1026", "38.1026° N", "106.65 W" or "-106.65".
  def self.coordinate(text)
    t = text.to_s.strip
    return nil unless t =~ /\A([+-]?\d+(?:\.\d+)?)\s*°?\s*([NSEW])?\z/i

    number = Regexp.last_match(1).to_f
    number = -number.abs if Regexp.last_match(2) && %w[S W].include?(Regexp.last_match(2).upcase)
    number
  end

  # ---------------------------------------------------------------- YAML ----

  # One front matter entry as text. Lists and long text are indented the way
  # the rest of the project writes them; geo keeps its one-line form.
  def self.yaml_entry(key, value)
    if key == "geo"
      return "geo: [#{value.map { |n| format_number(n) }.join(', ')}]\n"
    end

    lines = YAML.dump({ key => value }, line_width: -1).sub(/\A---[^\n]*\n/, "").lines
    lines.each_with_index.map { |line, i| i.zero? ? line : "  #{line}" }.join
  end

  def self.format_number(number)
    number == number.to_i ? number.to_i.to_s : number.round(6).to_s
  end

  # ------------------------------------------------------------- reading ----

  def self.google_sheet_csv_url(link)
    uri = URI.parse(link)
    return link unless uri.host && uri.host.end_with?("google.com")

    if uri.path =~ %r{\A/document/}
      raise Fatal, "That link is to a Google Doc, which is a page of writing. The collection is read from a " \
                   "Google Sheet: one row for each object, one column for each fact. Put the link to the sheet " \
                   "in its place."
    end
    return link unless uri.path =~ %r{\A/spreadsheets/}

    gid = link[/[#&?]gid=(\d+)/, 1]
    if uri.path =~ %r{\A/spreadsheets/d/e/([^/]+)}
      url = "https://docs.google.com/spreadsheets/d/e/#{Regexp.last_match(1)}/pub?output=csv"
      url += "&gid=#{gid}&single=true" if gid
      url
    elsif uri.path =~ %r{\A/spreadsheets/d/([^/]+)}
      url = "https://docs.google.com/spreadsheets/d/#{Regexp.last_match(1)}/export?format=csv"
      url += "&gid=#{gid}" if gid
      url
    else
      link
    end
  rescue URI::InvalidURIError
    raise Fatal, "That does not look like a link: #{link}"
  end

  # A Google Drive "share" link opens a viewer page. This is the same file as
  # a download.
  def self.direct_image_url(link)
    if link =~ %r{drive\.google\.com/file/d/([^/?#]+)} || link =~ %r{drive\.google\.com/(?:open|uc)\?(?:.*&)?id=([^&#]+)}
      return "https://drive.google.com/uc?export=download&id=#{Regexp.last_match(1)}"
    end

    link
  end

  def self.fetch(url, limit_bytes, redirects = 6)
    raise Fatal, "Too many redirects while fetching #{url}" if redirects.zero?

    uri = URI.parse(url)
    raise Fatal, "Only http and https links can be read: #{url}" unless uri.is_a?(URI::HTTP)

    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = uri.scheme == "https"
    http.open_timeout = 20
    http.read_timeout = 60
    request = Net::HTTP::Get.new(uri.request_uri, "User-Agent" => "xanthan-collection-import")
    too_large = "#{url} is larger than #{limit_bytes / 1024 / 1024} MB."
    location = nil
    body = String.new
    content_type = ""
    # Read in pieces, so a link to a two-hour film is given up on at the
    # limit and not after the whole of it has arrived.
    http.request(request) do |response|
      case response
      when Net::HTTPRedirection
        location = response["location"]
      when Net::HTTPSuccess
        raise TooLarge, too_large if response["content-length"].to_i > limit_bytes

        content_type = response["content-type"].to_s
        response.read_body do |piece|
          body << piece
          raise TooLarge, too_large if body.bytesize > limit_bytes
        end
      else
        raise Fatal, "#{response.code} #{response.message}"
      end
    end
    return fetch(URI.join(url, location).to_s, limit_bytes, redirects - 1) if location

    [body, content_type]
  rescue SocketError, Timeout::Error, SystemCallError, OpenSSL::SSL::SSLError => e
    raise Fatal, "could not connect (#{e.class.name.split('::').last})"
  end

  def self.read_source(source)
    if source =~ %r{\Ahttps?://}i
      url = google_sheet_csv_url(source)
      begin
        body, type = fetch(url, MAX_SHEET_BYTES)
      rescue Fatal => e
        hint = if e.message.start_with?("401", "403")
                 " The sheet is private. In the sheet, choose Share, set General access to " \
                 "\"Anyone with the link\" as a Viewer, and run this again."
               elsif e.message.start_with?("404", "410", "400")
                 " There is no sheet at that link. Copy the link again from the sheet's address bar."
               else
                 ""
               end
        raise Fatal, "The sheet could not be read (#{e.message}).#{hint}"
      end
      body = body.dup.force_encoding("UTF-8")
      if type.include?("text/html") || body.lstrip[0, 200] =~ /\A<(!doctype|html)/i
        raise Fatal, "A sign-in page came back where the sheet should be, which means the sheet is private. " \
                     "In the sheet, choose Share, set General access to \"Anyone with the link\" as a Viewer, " \
                     "and run this again."
      end
      [body, source]
    else
      raise Fatal, "There is no file called #{source}." unless File.file?(source)

      [File.read(source, encoding: "UTF-8"), source]
    end
  end

  def self.parse_sheet(text)
    # A CSV saved from Excel on Windows is often not UTF-8. Reading it as
    # Windows-1252 gets the accents right far more often than not.
    text = text.dup.force_encoding("Windows-1252").encode("UTF-8") unless text.valid_encoding?
    text = text.sub(/\A\uFEFF/, "")

    begin
      table = CSV.parse(text)
    rescue CSV::MalformedCSVError => e
      raise Fatal, "The sheet is not valid CSV (#{e.message}). A stray double quote in a cell is the usual cause."
    end
    table.shift while table.first && table.first.all? { |cell| clean(cell).empty? }
    raise Fatal, "The sheet is empty." if table.empty?

    headings = table.shift.map { |h| clean(h) }
    [headings, table]
  end

  # ------------------------------------------------------------- columns ----

  Column = Struct.new(:index, :heading, :field, :private)

  def self.read_columns(headings)
    seen = {}
    headings.each_with_index.map do |heading, index|
      next nil if heading.empty?

      hidden = heading.start_with?("_")
      field = hidden ? nil : FIELD_FOR[normalize_heading(heading)]
      # Two columns that mean the same field: the first one is the field, the
      # second is kept as a fact under its own heading rather than lost.
      if field
        field = nil if seen[field]
        seen[field] = true if field
      end
      Column.new(index, heading, field, hidden)
    end.compact
  end

  # --------------------------------------------------------------- pages ----

  # Front matter as [key, text] pairs, one per top-level entry, with comments
  # and blank lines kept as entries whose key is nil. Only good enough for
  # front matter, which is all it is asked to read.
  def self.top_level_entries(front_matter)
    entries = []
    front_matter.each_line do |line|
      line += "\n" unless line.end_with?("\n")
      if line =~ /\A["']?([A-Za-z0-9_][^:"'\n]*?)["']?\s*:(\s|\z)/
        entries << [Regexp.last_match(1).strip, line.dup]
      elsif line =~ /\A(\s|- |-\z)/ && entries.any? && line.strip != ""
        entries.last[1] << line
      else
        entries << [nil, line.dup]
      end
    end
    entries
  end

  # Returns [yours, body]: the front matter that belongs to the person, and
  # everything after the front matter, both exactly as they were written.
  def self.split_page(text, sheet_keys)
    match = text.match(/\A---[ \t]*\r?\n(.*?)^---[ \t]*(?:\r?\n|\z)(.*)\z/m)
    return ["", text] unless match

    front_matter = match[1]
    body = match[2]
    lines = front_matter.lines
    yours_at = lines.index { |l| l.start_with?(YOURS_MARK_START) }
    sheet_at = lines.index { |l| l.start_with?(SHEET_MARK_START) }

    if yours_at && sheet_at && sheet_at < yours_at
      # Anything a person wrote above the sheet's line is theirs too.
      above = lines[0...sheet_at].join
      yours = above + lines[(yours_at + 1)..-1].join
    else
      # A page written by hand, or one whose marker lines were removed. What
      # the sheet supplies is replaced; every other line is kept as theirs.
      kept = top_level_entries(front_matter).reject do |key, entry_text|
        sheet_keys.include?(key) ||
          entry_text.start_with?(SHEET_MARK_START) || entry_text.start_with?(YOURS_MARK_START)
      end
      yours = kept.map { |_, entry_text| entry_text }.join
    end
    [yours, body]
  end

  def self.sheet_made?(text)
    front = text[/\A---[ \t]*\r?\n(.*?)^---[ \t]*(?:\r?\n|\z)/m, 1]
    !front.nil? && front.lines.any? { |l| l.start_with?(SHEET_MARK_START) }
  end

  def self.body_blank?(text)
    match = text.match(/\A---[ \t]*\r?\n(.*?)^---[ \t]*(?:\r?\n|\z)(.*)\z/m)
    match.nil? ? text.strip.empty? : match[2].strip.empty?
  end

  def self.build_page(facts, yours, body, new_layout)
    out = +"---\n"
    out << SHEET_MARK << "\n"
    WRITE_ORDER.each { |key| out << yaml_entry(key, facts[key]) if facts.key?(key) }
    out << YOURS_MARK << "\n"
    yours = "" if yours.nil?
    # A page with no layout is published as bare text, so one is always there.
    yours = "layout: #{new_layout}\n#{yours}" unless top_level_entries(yours).any? { |key, _| key == "layout" }
    out << yours
    out << "\n" unless out.end_with?("\n")
    out << "---\n"
    out << (body.nil? ? "" : body)
    out
  end

  # -------------------------------------------------------------- images ----

  def self.image_kind(bytes)
    head = bytes.byteslice(0, 16).to_s.b
    return "jpg"  if head.start_with?("\xFF\xD8\xFF".b)
    return "png"  if head.start_with?("\x89PNG".b)
    return "gif"  if head.start_with?("GIF8".b)
    return "webp" if head.start_with?("RIFF".b) && head.byteslice(8, 4) == "WEBP".b
    return "avif" if head.byteslice(4, 8).to_s.include?("ftypavif".b)
    return "svg"  if bytes.byteslice(0, 400).to_s.b =~ /<svg[\s>]/i

    nil
  end

  def self.safe_file_name(name)
    base = File.basename(name.to_s).unicode_normalize(:nfd).gsub(/\p{Mn}/, "")
    base.gsub(/[^A-Za-z0-9._-]+/, "-").gsub(/\A[-.]+|-+\z/, "")
  end

  # The name a downloaded picture is saved under: the link's own file name
  # when it has a usable one, otherwise the object's name.
  # The file name at the end of a web address, with %20 and the like turned
  # back into the characters they stand for before the name is made safe.
  def self.url_file_name(url)
    path = URI.parse(url).path.to_s
    begin
      safe_file_name(URI.decode_www_form_component(path))
    rescue ArgumentError, EncodingError
      safe_file_name(path)
    end
  end

  def self.download_name(url, slug)
    name = url_file_name(url)
    extension = File.extname(name).delete(".").downcase
    stem = name.sub(/\.[^.]*\z/, "")
    stem = slug if stem.empty? || !IMAGE_TYPES.include?(extension)
    [stem[0, 80], IMAGE_TYPES.include?(extension) ? extension : nil]
  rescue URI::InvalidURIError
    [slug, nil]
  end

  # True only when the file is there under exactly this name. A Mac or a
  # Windows computer will find "Jar.JPG" when asked for "jar.jpg"; the server
  # that publishes the site will not, so the names are compared letter by letter.
  def self.exact_file?(path)
    return false unless File.file?(path)

    parts = path.split("/").reject(&:empty?)
    parent = path.start_with?("/") ? "/" : "."
    parts.all? do |part|
      found = part == "." || Dir.children(parent).include?(part)
      parent = File.join(parent, part)
      found
    end
  end

  def self.case_twin(directory, name)
    return nil unless File.directory?(directory)

    Dir.children(directory).find { |entry| entry.downcase == name.downcase && entry != name }
  end

  # ----------------------------------------------------------------- run ----

  Result = Struct.new(:created, :updated, :adopted, :unchanged, :orphans, :removed,
                      :problems, :downloads, :rows, :source, :columns, :data_written,
                      :media_downloads)

  def self.run(options)
    folder = options[:folder]
    raise Fatal, "The folder name can only use letters, digits and hyphens: #{folder}" unless folder =~ /\A[A-Za-z0-9][A-Za-z0-9_-]*\z/

    text, source = read_source(options[:source])
    headings, table = parse_sheet(text)
    columns = read_columns(headings)
    title_column = columns.find { |c| c.field == "title" }
    unless title_column
      shown = headings.reject(&:empty?).map { |h| "\"#{h}\"" }.join(", ")
      raise Fatal, "The sheet has no Title column, and every object needs a title. Its first row is the " \
                   "column headings; one of them should be Title. The headings found were: #{shown}."
    end

    result = Result.new([], [], [], [], [], [], [], 0, 0, source, columns, false, 0)
    taken = {}
    wanted = {}
    no_picture = []

    table.each_with_index do |cells, i|
      row_number = i + 2
      next if cells.all? { |cell| clean(cell).empty? }

      result.rows += 1
      values = {}
      extra = []
      columns.each do |column|
        next if column.private

        value = clean(cells[column.index])
        next if value.empty?

        column.field ? values[column.field] = value : extra << { "label" => fact_label(column.heading), "value" => value }
      end

      # A sheet kept for a catalogue often has a Format column of file types
      # (image/jpeg) and no column for what the thing is made of. A file type
      # is not a medium, so it goes with the other facts under its own name.
      if values["medium"] =~ FILE_TYPE
        heading = columns.find { |c| c.field == "medium" }.heading
        extra << { "label" => fact_label(heading), "value" => values.delete("medium") }
      end

      title = values["title"]
      unless title
        result.problems << "Row #{row_number} has no title, so no page was made for it."
        next
      end
      label = "Row #{row_number} (#{title})"

      slug = slugify(values["id"] || title)
      if slug.empty?
        slug = "#{folder.sub(/s\z/, '')}-#{row_number}"
        result.problems << "#{label}: a page name could not be made from the title, so the page is called " \
                           "#{slug}. Add an ID column to choose the name yourself; without one, the name " \
                           "changes if the row moves."
      end
      if taken[slug]
        cause = values["id"] ? "the same ID" : "the same title"
        result.problems << "#{label} has #{cause} as row #{taken[slug]}, so no page was made for it. " \
                           "Give each row its own value in an ID column."
        next
      end
      taken[slug] = row_number

      facts = { "title" => title }
      %w[summary description category object-date maker placename medium dimensions
         collection accession author].each do |key|
        facts[key] = values[key] if values[key]
      end
      # "Image;StillImage" is a list in the sheet and reads as one on the page.
      facts["category"] = split_on_semicolons(facts["category"]).join(", ") if facts["category"]

      # Tiles, cards and search results print the summary. A sheet with only
      # a longer description lends them its opening.
      facts["summary"] = opening(values["description"]) if values["description"] && !values["summary"]

      # Year: the sheet's own, or read out of the date.
      if values["year"]
        year = sort_year(values["year"])
        if year
          facts["year"] = year
        else
          result.problems << "#{label}: the year \"#{values['year']}\" is not a number, so it was left out. " \
                             "Use a plain year such as 1890, or -300 for 300 BCE."
        end
      elsif values["object-date"]
        year = sort_year(values["object-date"])
        facts["year"] = year if year
      end

      # Coordinates.
      lat_text = values["latitude"]
      lng_text = values["longitude"]
      if values["geo"] && !lat_text && !lng_text
        parts = values["geo"].delete("[]()").strip.split(/\s*[,;]\s*|\s+(?=[+-]?\d)/)
        lat_text, lng_text = parts if parts.length == 2
        result.problems << "#{label}: the coordinates \"#{values['geo']}\" should be two numbers, latitude then " \
                           "longitude, such as 35.0844, -106.6504. The object was left off the map." if parts.length != 2
      end
      if lat_text || lng_text
        lat = coordinate(lat_text)
        lng = coordinate(lng_text)
        if lat.nil? || lng.nil?
          result.problems << "#{label}: the map needs both a latitude and a longitude, as plain numbers such as " \
                             "35.0844 and -106.6504. The object was left off the map."
        elsif lat.abs > 90 && lng.abs <= 90
          result.problems << "#{label}: latitude #{format_number(lat)} is off the globe. The two numbers look " \
                             "swapped: latitude comes first. The object was left off the map."
        elsif lat.abs > 90 || lng.abs > 180
          result.problems << "#{label}: the coordinates #{format_number(lat)}, #{format_number(lng)} are off the " \
                             "globe. The object was left off the map."
        else
          facts["geo"] = [lat, lng]
        end
      end

      if values["record-url"]
        if values["record-url"] =~ %r{\Ahttps?://\S+\z}i
          facts["record-url"] = values["record-url"]
        else
          result.problems << "#{label}: \"#{values['record-url']}\" is not a web address, so the link was left out. " \
                             "It should start with https://"
        end
      end

      facts["tags"] = split_list(values["tags"]).map { |t| tagify(t) }.uniq if values["tags"]
      facts["alt-text"] = values["alt-text"] if values["alt-text"]
      facts["image-credit"] = values["image-credit"] if values["image-credit"]

      if values["position"]
        if values["position"] =~ /\A-?\d+(\.\d+)?\z/
          facts["position"] = values["position"].include?(".") ? values["position"].to_f : values["position"].to_i
        else
          result.problems << "#{label}: the position \"#{values['position']}\" is not a number, so it was left out."
        end
      end
      facts["published"] = false if values["published"] && falsy?(values["published"])
      facts["facts"] = extra unless extra.empty?

      page_dir = File.join(folder, slug)
      media = resolve_media(values["media"], folder, slug, page_dir, label, options, result)
      if media
        facts["media"] = media
        facts["media-caption"] = values["media-caption"] if values["media-caption"]
      end
      thumbnail = resolve_image(values["image"], folder, slug, page_dir, label, options, result)
      facts["thumbnail"] = thumbnail if thumbnail
      no_picture << row_number unless values["image"]

      wanted[slug] = [facts, page_dir, title]
    end

    raise Fatal, "The sheet has column headings but no rows under them." if result.rows.zero?

    if no_picture.any? && columns.any? { |c| c.field == "image" }
      rows = no_picture.first(20).join(", ")
      rows += ", and #{no_picture.size - 20} more" if no_picture.size > 20
      result.problems << "#{count(no_picture.size, 'row')} #{no_picture.size == 1 ? 'has' : 'have'} nothing in the " \
                         "picture column: #{no_picture.size == 1 ? 'row' : 'rows'} #{rows}."
    end

    write_pages(wanted, options, result)
    find_orphans(wanted, folder, options, result)
    save_data(headings, table, columns, options, result)
    result
  end

  # Works out what the page's thumbnail should say, downloading the picture
  # first when the sheet gives a web address for it.
  def self.resolve_image(value, folder, slug, page_dir, label, options, result)
    return nil if value.nil? || value.empty?

    images_dir = File.join(page_dir, "images")
    if value =~ %r{\Ahttps?://}i
      stem, extension = download_name(value, slug)
      existing = IMAGE_TYPES.map { |e| "#{stem}.#{e}" }.find { |n| exact_file?(File.join(images_dir, n)) }
      return "images/#{existing}" if existing

      result.downloads += 1
      return "images/#{stem}.#{extension || 'jpg'}" if options[:preview]

      begin
        bytes, = fetch(direct_image_url(value), MAX_IMAGE_BYTES)
      rescue Fatal => e
        result.downloads -= 1
        result.problems << "#{label}: the picture could not be downloaded (#{e.message}). The page was made without one."
        return nil
      end
      kind = image_kind(bytes)
      unless kind
        result.downloads -= 1
        result.problems << "#{label}: the picture's link does not lead to a picture. It may lead to a page that " \
                           "shows one, or to a file that is not shared. The page was made without one."
        return nil
      end
      name = "#{stem}.#{kind}"
      FileUtils.mkdir_p(images_dir)
      File.binwrite(File.join(images_dir, name), bytes)
      return "images/#{name}"
    end

    # A file already in the repository: beside the page, in the shared
    # pictures folder, or a path from the top of the site.
    shared_dir = File.join("assets", "images", folder)
    name = value.sub(%r{\A/+}, "")
    if name.include?("..")
      result.problems << "#{label}: the picture \"#{value}\" is not a file name. The page was made without one."
      return nil
    end
    extension = File.extname(name).delete(".").downcase
    unless extension.empty? || IMAGE_TYPES.include?(extension)
      elsewhere = MEDIA_TYPES.include?(extension) ? " Sound, video and PDFs go in a Media column." : ""
      result.problems << "#{label}: \"#{value}\" is not a picture a web page can show. The picture column takes " \
                         "JPEG, PNG, GIF, WebP, AVIF or SVG files.#{elsewhere} The page was made without one."
      return nil
    end
    return "images/#{name}" if exact_file?(File.join(images_dir, name))
    return name if name.include?("/") && exact_file?(File.join(page_dir, name))
    return "/#{shared_dir}/#{name}" if exact_file?(File.join(shared_dir, name))
    return "/#{name}" if name.include?("/") && exact_file?(name)

    twin = case_twin(images_dir, name) || case_twin(shared_dir, name)
    hint = if twin
             " There is a file called \"#{twin}\". Names have to match exactly, capital letters included."
           else
             " Upload it to #{shared_dir}/ or to #{images_dir}/."
           end
    result.problems << "#{label}: there is no picture called \"#{value}\".#{hint} The page was made without one."
    nil
  end

  # What kind of sound, video or document these bytes are, as a file
  # extension, or nil. Read from the file itself, as for pictures: a link's
  # name says little, and a sign-in page arrives with a perfectly good name.
  def self.media_kind(bytes)
    head = bytes.byteslice(0, 16).to_s.b
    return "pdf"  if head.start_with?("%PDF".b)
    return "mp3"  if head.start_with?("ID3".b)
    return "wav"  if head.start_with?("RIFF".b) && head.byteslice(8, 4) == "WAVE".b
    return "ogg"  if head.start_with?("OggS".b)
    return "webm" if head.start_with?("\x1A\x45\xDF\xA3".b)
    if head.byteslice(4, 4) == "ftyp".b
      brand = head.byteslice(8, 4).to_s
      return "mov" if brand.start_with?("qt".b)
      return "m4a" if brand.start_with?("M4A".b) || brand.start_with?("M4B".b)

      return "mp4"
    end
    # An MP3 with no tag at the front starts straight in with a sound frame.
    return "mp3" if head.bytesize > 1 && head.getbyte(0) == 0xFF && (head.getbyte(1) & 0xE0) == 0xE0

    nil
  end

  # Works out what the page's media line should say. A YouTube or Vimeo link
  # is kept as it is: the video stays there. Any other web address is
  # downloaded once into the object's folder, so the site holds its own copy.
  # A file name is looked for in the site.
  def self.resolve_media(value, folder, slug, page_dir, label, options, result)
    return nil if value.nil? || value.empty?
    return value if value =~ HOSTED_VIDEO

    takes = "The Media column takes MP3, M4A, WAV or OGG sound, MP4 or WebM video, a PDF, " \
            "or a link to a video on YouTube or Vimeo."
    media_dir = File.join(page_dir, "media")
    if value =~ %r{\Ahttps?://}i
      stem = begin
        url_file_name(value).sub(/\.[^.]*\z/, "")
      rescue URI::InvalidURIError
        ""
      end
      stem = slug if stem.empty?
      stem = stem[0, 80]
      existing = MEDIA_TYPES.map { |e| "#{stem}.#{e}" }.find { |n| exact_file?(File.join(media_dir, n)) }
      return "media/#{existing}" if existing

      result.media_downloads += 1
      if options[:preview]
        extension = File.extname(URI.parse(value).path.to_s).delete(".").downcase rescue ""
        return "media/#{stem}.#{MEDIA_TYPES.include?(extension) ? extension : 'mp3'}"
      end

      begin
        bytes, = fetch(direct_image_url(value), MAX_MEDIA_BYTES)
      rescue TooLarge
        result.media_downloads -= 1
        result.problems << "#{label}: the media file is larger than #{MAX_MEDIA_BYTES / 1024 / 1024} MB, which is " \
                           "more than a site on GitHub should hold. Put a video that size on YouTube or Vimeo " \
                           "and give that link in the sheet, or make the file smaller. The page was made without it."
        return nil
      rescue Fatal => e
        result.media_downloads -= 1
        result.problems << "#{label}: the media file could not be downloaded (#{e.message}). " \
                           "The page was made without it."
        return nil
      end
      kind = media_kind(bytes)
      if kind == "mov"
        result.media_downloads -= 1
        result.problems << "#{label}: the media link leads to a QuickTime (.mov) video, which most browsers " \
                           "will not play. Export it as MP4 and link to that. The page was made without it."
        return nil
      end
      unless kind
        result.media_downloads -= 1
        result.problems << "#{label}: the media link does not lead to a sound file, a video or a PDF. It may " \
                           "lead to a page that shows one, or to a file that is not shared. #{takes} " \
                           "The page was made without it."
        return nil
      end
      name = "#{stem}.#{kind}"
      FileUtils.mkdir_p(media_dir)
      File.binwrite(File.join(media_dir, name), bytes)
      return "media/#{name}"
    end

    shared_dir = File.join("assets", "media", folder)
    name = value.sub(%r{\A/+}, "")
    if name.include?("..")
      result.problems << "#{label}: the media file \"#{value}\" is not a file name. The page was made without it."
      return nil
    end
    extension = File.extname(name).delete(".").downcase
    unless MEDIA_TYPES.include?(extension)
      advice = extension == "mov" ? " Export a .mov video as MP4 first." : ""
      advice = " Pictures go in the Image column." if IMAGE_TYPES.include?(extension)
      result.problems << "#{label}: \"#{value}\" is not something the media player can show. #{takes}#{advice} " \
                         "The page was made without it."
      return nil
    end
    return "media/#{name}" if exact_file?(File.join(media_dir, name))
    return name if name.include?("/") && exact_file?(File.join(page_dir, name))
    return "/#{shared_dir}/#{name}" if exact_file?(File.join(shared_dir, name))
    return "/#{name}" if name.include?("/") && exact_file?(name)

    twin = case_twin(media_dir, name) || case_twin(shared_dir, name)
    hint = if twin
             " There is a file called \"#{twin}\". Names have to match exactly, capital letters included."
           else
             " Upload it to #{shared_dir}/ or to #{media_dir}/."
           end
    result.problems << "#{label}: there is no media file called \"#{value}\".#{hint} The page was made without it."
    nil
  end

  def self.write_pages(wanted, options, result)
    wanted.each_value do |facts, page_dir, title|
      path = File.join(page_dir, "index.md")
      if File.file?(path)
        old = File.read(path, encoding: "UTF-8")
        yours, body = split_page(old, facts.keys)
        new = build_page(facts, yours, body, options[:layout])
        if new == old
          result.unchanged << [path, title]
          next
        end
        (sheet_made?(old) ? result.updated : result.adopted) << [path, title]
      else
        new = build_page(facts, nil, nil, options[:layout])
        result.created << [path, title]
      end
      next if options[:preview]

      FileUtils.mkdir_p(page_dir)
      File.write(path, new, encoding: "UTF-8")
    end
  end

  # Pages the import made on an earlier run whose rows have since gone.
  def self.find_orphans(wanted, folder, options, result)
    return unless File.directory?(folder)

    Dir.children(folder).sort.each do |slug|
      path = File.join(folder, slug, "index.md")
      next if wanted.key?(slug) || !File.file?(path)

      text = File.read(path, encoding: "UTF-8")
      next unless sheet_made?(text)

      if options[:prune] && body_blank?(text)
        result.removed << path
        FileUtils.rm_rf(File.join(folder, slug)) unless options[:preview]
      else
        result.orphans << [path, body_blank?(text)]
      end
    end
  end

  # The copy of the sheet the site keeps: the same rows, without the private
  # columns and the empty rows.
  def self.save_data(headings, table, columns, options, result)
    return if options[:preview]
    # A site whose only copy of the collection is this file keeps it exactly
    # as its owner wrote it.
    return if File.expand_path(options[:source]) == File.expand_path(DATA_FILE)

    keep = columns.reject(&:private).map(&:index)
    csv = CSV.generate do |out|
      out << keep.map { |i| headings[i] }
      table.each do |cells|
        next if cells.all? { |cell| clean(cell).empty? }

        out << keep.map { |i| clean(cells[i]) }
      end
    end
    old = File.file?(DATA_FILE) ? File.read(DATA_FILE, encoding: "UTF-8") : nil
    return if old == csv

    File.write(DATA_FILE, csv, encoding: "UTF-8")
    result.data_written = true
  end

  # -------------------------------------------------------------- report ----

  def self.report(result, options)
    out = []
    preview = options[:preview]
    out << (preview ? "Preview only. Nothing was changed." : "Collection imported.")
    out << ""
    out << "Read #{count(result.rows, 'row')} from #{describe_source(result.source)}"

    used = result.columns.reject(&:private)
    known = used.select(&:field).map(&:heading)
    extra = used.reject(&:field).map(&:heading)
    hidden = result.columns.select(&:private).map(&:heading)
    out << "Columns understood: #{known.join(', ')}"
    out << "Columns shown as extra facts: #{extra.join(', ')}" unless extra.empty?
    out << "Columns kept private (their names start with _): #{hidden.join(', ')}" unless hidden.empty?
    out << ""

    will = preview ? "to " : ""
    list(out, "#{count(result.created.size, 'new page')} #{will}#{preview ? 'make' : 'made'}", result.created, "+")
    list(out, "#{count(result.updated.size, 'page')} #{will}#{preview ? 'update' : 'updated'} from the sheet", result.updated, "~")
    list(out, "#{count(result.adopted.size, 'page')} written by hand #{preview ? 'to be matched' : 'matched'} to a row " \
              "(the writing is kept; the facts now come from the sheet)", result.adopted, "~") unless result.adopted.empty?
    out << "#{count(result.unchanged.size, 'page')} already up to date"
    if result.downloads.positive?
      out << "#{count(result.downloads, 'picture')} #{preview ? 'to download' : 'downloaded'}"
    end
    if result.media_downloads.positive?
      out << "#{count(result.media_downloads, 'sound, video or PDF file')} #{preview ? 'to download' : 'downloaded'}"
    end
    unless result.removed.empty?
      out << ""
      out << "#{count(result.removed.size, 'page')} #{preview ? 'to remove' : 'removed'}, because the row is gone and nothing had been written on the page:"
      result.removed.each { |path| out << "  - #{path}" }
    end
    unless result.orphans.empty?
      out << ""
      out << "#{count(result.orphans.size, 'page')} no longer in the sheet, left where #{result.orphans.size == 1 ? 'it is' : 'they are'}:"
      result.orphans.each do |path, blank|
        note = if !blank
                 "has writing on it, so it is never removed for you"
               elsif options[:prune]
                 "left alone"
               else
                 "nothing written on it; run again with the remove option to delete it"
               end
        out << "  ? #{path}  (#{note})"
      end
    end
    unless result.problems.empty?
      out << ""
      out << "#{count(result.problems.size, 'thing')} to look at:"
      result.problems.each { |problem| out << "  ! #{problem}" }
    end
    if !preview && File.expand_path(options[:source]) != File.expand_path(DATA_FILE)
      out << ""
      out << (result.data_written ? "Saved the sheet's rows to #{DATA_FILE}." : "#{DATA_FILE} was already up to date.")
    end
    out.join("\n")
  end

  def self.count(number, noun)
    "#{number} #{noun}#{number == 1 ? '' : 's'}"
  end

  def self.describe_source(source)
    source =~ %r{\Ahttps?://}i ? "the sheet at #{source}" : source
  end

  def self.list(out, heading, items, mark)
    out << heading
    items.first(200).each { |path, title| out << "  #{mark} #{path}  #{title}" }
    out << "  … and #{items.size - 200} more" if items.size > 200
  end

  # ------------------------------------------------------------- options ----

  def self.config_value(key)
    return nil unless File.file?("_config.yml")

    config = YAML.safe_load(File.read("_config.yml", encoding: "UTF-8"),
                            permitted_classes: [Date, Time, Symbol], aliases: true) || {}
    value = config[key]
    value.is_a?(String) && !value.strip.empty? ? value.strip : nil
  rescue Psych::Exception
    nil
  end

  def self.parse_arguments(argv)
    options = { preview: false, prune: false, folder: nil, source: nil, layout: "record" }
    args = argv.dup
    until args.empty?
      arg = args.shift
      case arg
      when "--preview" then options[:preview] = true
      when "--prune"   then options[:prune] = true
      when "--folder"  then options[:folder] = args.shift
      when "--layout"  then options[:layout] = args.shift
      when "-h", "--help"
        puts File.read(__FILE__)[/^# Collection import.*?(?=^require)/m].gsub(/^# ?/, "")
        exit 0
      when /\A--/ then raise Fatal, "Unknown option #{arg}. Run with --help to see the options."
      else options[:source] = arg
      end
    end
    options[:folder] ||= config_value("collection_folder") || "objects"
    raise Fatal, "The layout name can only use letters, digits and hyphens." unless options[:layout] =~ /\A[A-Za-z0-9_-]+\z/

    options[:source] = nil if options[:source].to_s.strip.empty?
    options[:source] ||= config_value("collection_sheet")
    options[:source] ||= DATA_FILE if File.file?(DATA_FILE)
    unless options[:source]
      raise Fatal, "There is no sheet to read. Add a line to _config.yml with the link to your sheet:\n\n" \
                   "  collection_sheet: https://docs.google.com/spreadsheets/d/...\n\n" \
                   "or put a file called #{DATA_FILE} at the top of the site."
    end
    options
  end

  def self.main(argv)
    unless File.file?("_config.yml")
      raise Fatal, "Run this from the top folder of the site, the one that holds _config.yml."
    end

    options = parse_arguments(argv)
    result = run(options)
    puts report(result, options)
    if ENV["GITHUB_ACTIONS"] == "true"
      result.problems.first(10).each { |problem| puts "::warning::#{problem}" }
    end
    0
  rescue Fatal => e
    puts "Stopped: #{e.message}"
    puts "Nothing was changed."
    puts "::error::#{e.message.tr("\n", ' ').squeeze(' ')}" if ENV["GITHUB_ACTIONS"] == "true"
    1
  end
end

exit CollectionImport.main(ARGV) if $PROGRAM_NAME == __FILE__
