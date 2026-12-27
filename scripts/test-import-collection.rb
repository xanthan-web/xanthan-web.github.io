# Tests for scripts/import-collection.rb
# ---------------------------------------
# Runs the collection import against awkward sheets in temporary folders and
# checks what it wrote, what it left alone, and what it said.
#
#   ruby scripts/test-import-collection.rb
#   /usr/bin/ruby scripts/test-import-collection.rb    # the Ruby macOS ships
#
# Run both after any change to the import. Nothing here touches the network or
# the site it is run from. This file is core's own: the sync does not copy it.

require "tmpdir"
require "fileutils"
require "digest"
require "yaml"
require "date"
SCRIPT = File.expand_path(ARGV[0] || File.join(__dir__, "import-collection.rb"))
load SCRIPT
CI = CollectionImport
$fails = 0; $passes = 0
def check(name, cond, detail = nil)
  if cond then $passes += 1 else $fails += 1; puts "FAIL: #{name}#{detail ? "\n      #{detail}" : ''}" end
end
def tree_digest(dir)
  Dir.glob("#{dir}/**/*", File::FNM_DOTMATCH).select { |f| File.file?(f) }.sort.map { |f| f + Digest::MD5.file(f).hexdigest }.join
end
def site
  Dir.mktmpdir("imp") do |dir|
    Dir.chdir(dir) do
      File.write("_config.yml", "title: Test\nlast: 2026-01-01\n")
      yield dir
    end
  end
end
def run_import(*args)
  out = `#{RUBY_ENGINE == 'ruby' ? RbConfig.ruby : 'ruby'} #{SCRIPT} #{args.join(' ')} 2>&1`
  [out, $?.exitstatus]
end
def front(path)
  text = File.read(path, encoding: "UTF-8")
  m = text.match(/\A---\n(.*?)^---\n(.*)\z/m)
  [YAML.safe_load(m[1], permitted_classes: [Date, Time]), m[2], m[1]]
end

# ---- sort_year
{ "1210" => 1210, "-300" => -300, "607 AH / 1210 CE" => 1210, "300 BCE" => -300, "300 B.C." => -300,
  "4th–5th century CE" => 350, "4th-5th century" => 350, "2nd century BC" => -150, "early 20th century" => 1950,
  "ca. 1890-95" => 1890, "c. 1500–1550" => 1500, "December 12, 1901" => 1901, "1890s" => 1890,
  "AD 79" => 79, "79 AD" => 79, "undated" => nil, "" => nil, "1920 advertisement" => 1920,
  "1850 Cedar Street" => 1850, "6th century CE" => 550, "1st century BCE" => -50, "12/05/1901" => 1901,
  "1066 AH" => nil, "1066 AH (1656)" => 1656, "dated 1065 AH/1654–55 CE" => 1654, "300–250 BCE" => -300,
  "dated 607 AH/1210 CE" => 1210, "ca. mid-5th–mid-6th century CE" => 550, "ca. 1575–87" => 1575, "900–1000" => 900,
  "mid-1st–late 2nd century CE" => 150, "first quarter of the 18th century" => 1750 }.each do |text, want|
  got = CI.sort_year(text)
  check("sort_year #{text.inspect}", got == want, "got #{got.inspect}, want #{want.inspect}")
end

# ---- coordinate
{ "38.1026" => 38.1026, "-106.65" => -106.65, "106.65 W" => -106.65, "38.1026° N" => 38.1026, "33°S" => -33.0,
  "abc" => nil, "" => nil, "12,5" => nil }.each do |text, want|
  check("coordinate #{text.inspect}", CI.coordinate(text) == want, "got #{CI.coordinate(text).inspect}")
end

# ---- slugify
{ "Bowl with Dragons" => "bowl-with-dragons", "Tête-à-tête, 1890!" => "tete-a-tete-1890", "  A  B  " => "a-b",
  "../../etc/passwd" => "etc-passwd", "龍" => "", "Potter's Wheel" => "potters-wheel" }.each do |text, want|
  check("slugify #{text.inspect}", CI.slugify(text) == want, "got #{CI.slugify(text).inspect}")
end

# ---- opening
{ "A short one." => "A short one.",
  "Photograph of St. Louis taken from the river, with two steamboats at the levee. A second sentence that goes on for a while." => "Photograph of St. Louis taken from the river, with two steamboats at the levee.",
  "One. Two. Three is the sentence that finally gets this past sixty characters. Four." => "One. Two. Three is the sentence that finally gets this past sixty characters.",
  ("word " * 80).strip => (("word " * 36).strip + "…") }.each do |text, want|
  got = CI.opening(text)
  check("opening #{text[0, 30].inspect}", got == want, "got #{got.inspect}\n      want #{want.inspect}")
end

# ---- google links
check("sheet edit link", CI.google_sheet_csv_url("https://docs.google.com/spreadsheets/d/ABC123/edit?usp=sharing") == "https://docs.google.com/spreadsheets/d/ABC123/export?format=csv")
check("sheet edit link gid", CI.google_sheet_csv_url("https://docs.google.com/spreadsheets/d/ABC123/edit#gid=77") == "https://docs.google.com/spreadsheets/d/ABC123/export?format=csv&gid=77")
check("sheet edit link gid query", CI.google_sheet_csv_url("https://docs.google.com/spreadsheets/d/ABC123/edit?gid=77#gid=77") == "https://docs.google.com/spreadsheets/d/ABC123/export?format=csv&gid=77")
check("published link", CI.google_sheet_csv_url("https://docs.google.com/spreadsheets/d/e/2PACX-xyz/pubhtml") == "https://docs.google.com/spreadsheets/d/e/2PACX-xyz/pub?output=csv")
check("published link gid", CI.google_sheet_csv_url("https://docs.google.com/spreadsheets/d/e/2PACX-xyz/pubhtml?gid=5&single=true") == "https://docs.google.com/spreadsheets/d/e/2PACX-xyz/pub?output=csv&gid=5&single=true")
check("other csv url untouched", CI.google_sheet_csv_url("https://example.org/data.csv") == "https://example.org/data.csv")
begin; CI.google_sheet_csv_url("https://docs.google.com/document/d/XYZ/edit"); check("doc link refused", false)
rescue CI::Fatal => e; check("doc link refused", e.message.include?("Google Doc")); end
check("drive file link", CI.direct_image_url("https://drive.google.com/file/d/FILEID/view?usp=sharing") == "https://drive.google.com/uc?export=download&id=FILEID")
check("drive open link", CI.direct_image_url("https://drive.google.com/open?id=FILEID") == "https://drive.google.com/uc?export=download&id=FILEID")
check("plain image link", CI.direct_image_url("https://example.org/a.jpg") == "https://example.org/a.jpg")

# ---- 1. fresh import, idempotence, preview
CSV1 = <<~CSV
  Title,ID,Summary,Date,Place,Latitude,Longitude,Medium,Held by,Tags,Image,Provenance,_Insurance value,Link
  Bowl with Dragons,,A glazed bowl: with a colon,607 AH / 1210 CE,"Tabriz, Iran",38.1026,46.3646,Glazed ceramic,The Met,ceramics; iconography,bowl.jpg,Bought in 1921,5000,https://example.org/1
  Head of the Buddha,buddha,"Stucco head, ""quoted""",4th–5th century CE,Gandhara,33.7408,72.7858,Stucco,The Met,"sculpture, religion",,,900,
  "Yes",,,1890,,,,,,Daily Life,,,,
CSV
site do |dir|
  File.write("sheet.csv", CSV1)
  FileUtils.mkdir_p("assets/images/objects"); File.binwrite("assets/images/objects/bowl.jpg", "\xFF\xD8\xFFfake")
  before = tree_digest(dir)
  out, code = run_import("sheet.csv", "--preview")
  check("preview exit 0", code == 0, out)
  check("preview changes nothing", tree_digest(dir) == before)
  check("preview says so", out.include?("Preview only. Nothing was changed.") && out.include?("3 new pages to make"), out)
  out, code = run_import("sheet.csv")
  check("import exit 0", code == 0, out)
  check("three pages", %w[bowl-with-dragons buddha yes].all? { |s| File.file?("objects/#{s}/index.md") }, Dir.glob("objects/*").inspect)
  fm, body, raw = front("objects/bowl-with-dragons/index.md")
  check("title", fm["title"] == "Bowl with Dragons")
  check("summary with colon survives", fm["summary"] == "A glazed bowl: with a colon")
  check("object-date", fm["object-date"] == "607 AH / 1210 CE")
  check("year derived", fm["year"] == 1210, fm["year"].inspect)
  check("geo", fm["geo"] == [38.1026, 46.3646], fm["geo"].inspect)
  check("geo one line", raw.include?("geo: [38.1026, 46.3646]"))
  check("placename", fm["placename"] == "Tabriz, Iran")
  check("collection", fm["collection"] == "The Met")
  check("tags", fm["tags"] == %w[ceramics iconography], fm["tags"].inspect)
  check("tags indented", raw.include?("tags:\n  - ceramics\n  - iconography\n"), raw)
  check("thumbnail shared folder", fm["thumbnail"] == "/assets/images/objects/bowl.jpg", fm["thumbnail"].inspect)
  check("extra fact", fm["facts"] == [{ "label" => "Provenance", "value" => "Bought in 1921" }], fm["facts"].inspect)
  check("record-url", fm["record-url"] == "https://example.org/1")
  check("private column not on page", !raw.include?("5000") && !raw.downcase.include?("insurance"))
  check("layout record", fm["layout"] == "record")
  check("body empty", body == "")
  check("markers", raw.include?(CI::SHEET_MARK) && raw.include?(CI::YOURS_MARK))
  fm2, = front("objects/buddha/index.md")
  check("id column names the page", fm2["title"] == "Head of the Buddha")
  check("quotes survive", fm2["summary"] == 'Stucco head, "quoted"')
  check("century year", fm2["year"] == 350)
  check("comma tags", fm2["tags"] == %w[sculpture religion])
  fm3, = front("objects/yes/index.md")
  check("title Yes stays a string", fm3["title"] == "Yes", fm3["title"].inspect)
  check("date 1890 stays a string", fm3["object-date"] == "1890", fm3["object-date"].inspect)
  check("tag hyphenated", fm3["tags"] == ["daily-life"])
  data = File.read("collection.csv")
  check("data file written", data.start_with?("Title,ID,Summary"))
  check("private column stripped from data", !data.include?("Insurance") && !data.include?("5000") && !data.include?(",900"))
  check("no-picture rows reported", out.include?("2 rows have nothing in the picture column: rows 3, 4."), out)
  after = tree_digest(dir)
  out, code = run_import("sheet.csv")
  check("second run changes nothing", tree_digest(dir) == after, out)
  check("second run reports up to date", out.include?("3 pages already up to date") && out.include?("0 new pages made"), out)

  # ---- 2. writing is kept; facts update
  page = "objects/bowl-with-dragons/index.md"
  text = File.read(page)
  text = text.sub("layout: record\n", "layout: record\nheader-position: center 38%\nnotes:\n  - mine\n") + "\nThis bowl is mine to describe.\n\n## A heading\n"
  File.write(page, text)
  File.write("sheet.csv", CSV1.sub("Glazed ceramic", "Fritware").sub("Bought in 1921", "Gift of a friend"))
  out, = run_import("sheet.csv")
  fm, body, raw = front(page)
  check("fact updated", fm["medium"] == "Fritware")
  check("extra fact updated", fm["facts"][0]["value"] == "Gift of a friend")
  check("body kept", body == "\nThis bowl is mine to describe.\n\n## A heading\n", body.inspect)
  check("yours kept", fm["header-position"] == "center 38%" && fm["notes"] == ["mine"] && raw.include?("header-position: center 38%\nnotes:\n  - mine\n"))
  check("reported as updated", out.include?("1 page updated from the sheet") && out.include?("2 pages already up to date"), out)

  # ---- 3. a column removed from the sheet leaves the page
  File.write("sheet.csv", CSV1.lines.map { |l| l.sub(/,[^,]*$/, "\n") }.join)   # drop Link column
  run_import("sheet.csv")
  fm, body, = front(page)
  check("dropped column removed from page", !fm.key?("record-url"))
  check("body still kept", body.include?("mine to describe"))

  # ---- 4. row removed: orphans and prune
  File.write("sheet.csv", CSV1.lines.first(2).join)   # only the bowl
  out, = run_import("sheet.csv")
  check("orphans reported", out.include?("2 pages no longer in the sheet") && File.file?("objects/buddha/index.md"), out)
  File.write("objects/yes/index.md", File.read("objects/yes/index.md") + "\nSome writing.\n")
  out, = run_import("sheet.csv", "--prune", "--preview")
  check("prune preview removes nothing", File.file?("objects/buddha/index.md") && out.include?("1 page to remove"), out)
  out, = run_import("sheet.csv", "--prune")
  check("prune removes blank page", !File.exist?("objects/buddha"), out)
  check("prune keeps written page", File.file?("objects/yes/index.md") && out.include?("has writing on it"), out)
end

# ---- 5. adoption of a hand-written page
site do |dir|
  FileUtils.mkdir_p("objects/bowl-with-dragons/images")
  File.binwrite("objects/bowl-with-dragons/images/bowl.jpg", "\xFF\xD8\xFFfake")
  hand = "---\ntitle: Old title\nlayout: base\nauthor: Your Name\n# a note to self\nheader-image: images/crop.jpg\nthumbnail: images/bowl.jpg\ntags:\n  - old\n---\n\n# Bowl with Dragons\n\nHand-written.\n"
  File.write("objects/bowl-with-dragons/index.md", hand)
  FileUtils.mkdir_p("objects/untouched"); File.write("objects/untouched/index.md", "---\ntitle: Untouched\nlayout: base\n---\nKeep me.\n")
  File.write("sheet.csv", "Title,Tags,Image,Alt,Description\nBowl with Dragons,ceramics,images/bowl.jpg,A bowl seen from above,\"First line of the label.\n\nSecond paragraph, with more.\"\n")
  out, = run_import("sheet.csv")
  fm, body, raw = front("objects/bowl-with-dragons/index.md")
  check("adopted title from sheet", fm["title"] == "Bowl with Dragons")
  check("adopted keeps layout base", fm["layout"] == "base")
  check("adopted keeps author and header image and comment", fm["author"] == "Your Name" && fm["header-image"] == "images/crop.jpg" && raw.include?("# a note to self"))
  check("adopted tags from sheet only", fm["tags"] == ["ceramics"] && raw.scan(/^tags:/).size == 1, raw)
  check("adopted thumbnail relative", fm["thumbnail"] == "images/bowl.jpg" && raw.scan(/^thumbnail:/).size == 1)
  check("alt-text written", fm["alt-text"] == "A bowl seen from above")
  check("multi-paragraph description kept", fm["description"] == "First line of the label.\n\nSecond paragraph, with more.", fm["description"].inspect)
  check("summary lent by description", fm["summary"] == "First line of the label. Second paragraph, with more.", fm["summary"].inspect)
  check("adopted body kept", body == "\n# Bowl with Dragons\n\nHand-written.\n")
  check("reported as matched", out.include?("1 page written by hand matched to a row"), out)
  check("hand-made page with no row untouched and unreported", File.read("objects/untouched/index.md").include?("Keep me.") && !out.include?("untouched"), out)
  d = tree_digest(dir); run_import("sheet.csv"); check("adoption idempotent", tree_digest(dir) == d)
end

# ---- 6. problems
site do |dir|
  FileUtils.mkdir_p("assets/images/objects"); File.binwrite("assets/images/objects/Jar.JPG", "x")
  File.write("sheet.csv", <<~CSV)
    Name,Latitude,Longitude,Coordinates,Photo,URL,Year,Order,Show
    ,1,2,,,,,,
    Swapped,-106.65,35.08,,,,,,
    Half,35.08,,,,,,,
    Words,,,"north of town",,,,,
    Fine,,,"35.0844, -106.6504",,,,2,
    Fine,,,,,,,,
    Missing picture,,,,jar.jpg,,,,
    Bad link,,,,,example.org/thing,,,
    Bad year,,,,,,long ago,,
    Hidden,,,,,,,,no
    龍,,,,,,,,
    ,,,,,,,,
  CSV
  out, code = run_import("sheet.csv")
  check("problems exit 0", code == 0, out)
  check("no title", out.include?("Row 2 has no title"), out)
  check("swapped", out.include?("Row 3 (Swapped): latitude -106.65 is off the globe") && out.include?("swapped"), out)
  check("half", out.include?("Row 4 (Half): the map needs both"), out)
  check("words", out.include?("Row 5 (Words): the coordinates \"north of town\" should be two numbers"), out)
  fm, = front("objects/fine/index.md")
  check("coordinates column", fm["geo"] == [35.0844, -106.6504], fm.inspect)
  check("position", fm["position"] == 2)
  check("duplicate", out.include?("Row 7 (Fine) has the same title as row 6"), out)
  check("case twin page has no thumbnail", !front("objects/missing-picture/index.md")[0].key?("thumbnail"))
  check("case twin", out.include?("there is no picture called \"jar.jpg\". There is a file called \"Jar.JPG\""), out)
  check("bad link", out.include?("\"example.org/thing\" is not a web address"), out)
  check("bad year", out.include?("the year \"long ago\" is not a number"), out)
  fm, = front("objects/hidden/index.md")
  check("published false", fm["published"] == false)
  check("non-latin title", File.file?("objects/object-12/index.md") && out.include?("a page name could not be made"), out)
  check("blank row ignored", out.include?("Read 11 rows"), out)
  fm, = front("objects/swapped/index.md")
  check("bad geo left out", !fm.key?("geo"))
end

# ---- 7. fatals
site do |dir|
  File.write("a.csv", "Maker,Date\nSomeone,1900\n")
  out, code = run_import("a.csv")
  check("no title column", code == 1 && out.include?("has no Title column") && out.include?("\"Maker\", \"Date\"") && out.include?("Nothing was changed."), out)
  File.write("b.csv", "")
  out, code = run_import("b.csv"); check("empty", code == 1 && out.include?("The sheet is empty."), out)
  File.write("c.csv", "Title\n")
  out, code = run_import("c.csv"); check("no rows", code == 1 && out.include?("no rows under them"), out)
  out, code = run_import("nope.csv"); check("no file", code == 1 && out.include?("There is no file called nope.csv"), out)
  out, code = run_import(); check("no source", code == 1 && out.include?("There is no sheet to read"), out)
  out, code = run_import("'https://docs.google.com/document/d/XYZ/edit'"); check("doc link", code == 1 && out.include?("Google Doc"), out)
  out, code = run_import("a.csv", "--folder", "../x"); check("bad folder", code == 1 && out.include?("folder name"), out)
  out, code = run_import("--bogus"); check("bad option", code == 1 && out.include?("Unknown option"), out)
  check("nothing written by fatals", !File.exist?("objects") && !File.exist?("collection.csv"))
end

# ---- 8. config, data file as the source, encodings
site do |dir|
  File.write("collection.csv", "\uFEFFTitle,_Private\r\nCaf\u00e9 sign,secret\r\n")
  out, code = run_import()
  check("collection.csv used when nothing else", code == 0 && File.file?("objects/cafe-sign/index.md"), out)
  check("own data file left exactly alone", File.read("collection.csv").include?("secret"))
  fm, = front("objects/cafe-sign/index.md"); check("accent kept", fm["title"] == "Café sign")
  File.binwrite("latin.csv", "Title\nCaf\xE9 menu\n")
  out, code = run_import("latin.csv"); fm, = front("objects/cafe-menu/index.md")
  check("windows-1252 read", fm["title"] == "Café menu", out)
  File.write("_config.yml", "title: T\ncollection_folder: items\ncollection_sheet: other.csv\n")
  File.write("other.csv", "Title\nFrom config\n")
  out, code = run_import()
  check("config sheet and folder", File.file?("items/from-config/index.md"), out)
  out, code = run_import("--help"); check("help", code == 0 && out.include?("Collection import for Xanthan sites"), out)
end

# ---- a sheet kept for a catalogue: lowercase headings, file types, files that are not pictures
check("label keeps capitals", CI.fact_label("Provenance") == "Provenance")
check("label keeps mixed case", CI.fact_label("ISBN") == "ISBN")
check("lowercase label gets a capital", CI.fact_label("source") == "Source")
check("underscores become spaces", CI.fact_label("date_acquired") == "Date acquired")
check("file type pattern", "image/jpeg" =~ CI::FILE_TYPE && "application/pdf" =~ CI::FILE_TYPE && "Brass and steel" !~ CI::FILE_TYPE && "oil/tempera" !~ CI::FILE_TYPE)
site do |dir|
  File.write("sheet.csv", <<~CSV)
    objectid,filename,title,type,format,source,rights
    demo_001,demo_001.jpg,A postcard,Image;StillImage,image/jpeg,Postcard Collection,In copyright
    demo_002,demo_002.pdf,A report,Text,application/pdf,Reports,
    demo_003,demo_003.mp3,A recording,Sound,audio/mp3,,
    demo_004,scan.tif,A scan,Image,Albumen print,,
  CSV
  FileUtils.mkdir_p("assets/images/objects")
  File.binwrite("assets/images/objects/demo_001.jpg", "\xFF\xD8\xFFfake")
  File.binwrite("assets/images/objects/demo_002.pdf", "%PDF-fake")
  out, code = run_import("sheet.csv")
  check("catalogue sheet exit 0", code == 0, out)
  fm, = front("objects/demo-001/index.md")
  check("underscore id becomes a hyphenated name", !fm.nil?)
  check("semicolon type reads as a list", fm["category"] == "Image, StillImage", fm["category"].inspect)
  check("file type is not a medium", fm["medium"].nil?, fm["medium"].inspect)
  check("file type kept as a fact", fm["facts"].include?({ "label" => "Format", "value" => "image/jpeg" }), fm["facts"].inspect)
  check("lowercase heading capitalised", fm["facts"].include?({ "label" => "Source", "value" => "Postcard Collection" }), fm["facts"].inspect)
  check("picture found", fm["thumbnail"] == "/assets/images/objects/demo_001.jpg", fm["thumbnail"].inspect)
  check("rights become the credit", fm["image-credit"] == "In copyright", fm["image-credit"].inspect)
  fm2, = front("objects/demo-002/index.md")
  check("pdf is not a thumbnail, even when the file is there", fm2["thumbnail"].nil?, fm2["thumbnail"].inspect)
  check("pdf message", out.include?('"demo_002.pdf" is not a picture a web page can show'), out)
  check("mp3 message", out.include?('"demo_003.mp3" is not a picture a web page can show'), out)
  check("tif message", out.include?('"scan.tif" is not a picture a web page can show'), out)
  fm4, = front("objects/demo-004/index.md")
  check("a real medium in a format column is kept", fm4["medium"] == "Albumen print", fm4["medium"].inspect)
  out2, = run_import("sheet.csv")
  check("catalogue sheet second run changes nothing", out2.include?("4 pages already up to date"), out2)
end

# ---- sound, video and documents
check("pdf bytes", CI.media_kind("%PDF-1.7 rest".b) == "pdf")
check("mp3 with a tag", CI.media_kind("ID3\x03\x00rest".b) == "mp3")
check("mp3 without a tag", CI.media_kind("\xFF\xFB\x90\x00rest".b) == "mp3")
check("wav bytes", CI.media_kind("RIFF\x00\x00\x00\x00WAVEfmt ".b) == "wav")
check("ogg bytes", CI.media_kind("OggS\x00\x02rest".b) == "ogg")
check("webm bytes", CI.media_kind("\x1A\x45\xDF\xA3rest".b) == "webm")
check("mp4 bytes", CI.media_kind("\x00\x00\x00\x18ftypisom\x00\x00".b) == "mp4")
check("m4a bytes", CI.media_kind("\x00\x00\x00\x18ftypM4A \x00\x00".b) == "m4a")
check("quicktime bytes", CI.media_kind("\x00\x00\x00\x14ftypqt  \x00\x00".b) == "mov")
check("a web page is not media", CI.media_kind("<!DOCTYPE html><html>".b).nil?)
check("a picture is not media", CI.media_kind("\xFF\xD8\xFF\xE0rest".b).nil?)
check("youtube link is hosted video", "https://www.youtube.com/watch?v=abcdefghijk" =~ CI::HOSTED_VIDEO)
check("short youtube link is hosted video", "https://youtu.be/abcdefghijk?t=90" =~ CI::HOSTED_VIDEO)
check("vimeo link is hosted video", "https://vimeo.com/123456789" =~ CI::HOSTED_VIDEO)
check("another site is not hosted video", "https://example.org/youtube.com/talk.mp4" !~ CI::HOSTED_VIDEO)
site do |dir|
  File.write("sheet.csv", <<~CSV)
    ID,Title,Image,Media,Media caption
    talk,A talk,,https://www.youtube.com/watch?v=abcdefghijk,Recorded in 2019
    interview,An interview,,interview.mp3,
    letter,A letter,,letter.pdf,The letter as a scan
    film,A film,,Film.MP4,
    home-movie,A home movie,,reel.mov,
    missing,A missing tape,,tape.mp3,
    wrong,A picture in the wrong place,,bowl.jpg,
    swapped,A recording in the picture column,song.mp3,,
    plain,No media at all,,,A caption with nothing to caption
  CSV
  FileUtils.mkdir_p("assets/media/objects")
  File.binwrite("assets/media/objects/interview.mp3", "ID3fake")
  FileUtils.mkdir_p("objects/letter/media")
  File.binwrite("objects/letter/media/letter.pdf", "%PDF-fake")
  File.binwrite("assets/media/objects/film.mp4", "fake")
  before_media = Dir.glob("{assets,objects}/**/*.{mp3,pdf,mp4}").sort
  out, code = run_import("sheet.csv", "--preview")
  check("media preview exit 0", code == 0, out)
  check("media preview makes nothing", !File.exist?("objects/talk"), Dir.glob("objects/*").inspect)
  out, code = run_import("sheet.csv")
  check("media import exit 0", code == 0, out)
  talk, = front("objects/talk/index.md")
  check("youtube link kept as it is", talk["media"] == "https://www.youtube.com/watch?v=abcdefghijk", talk["media"].inspect)
  check("media caption written", talk["media-caption"] == "Recorded in 2019", talk["media-caption"].inspect)
  interview, = front("objects/interview/index.md")
  check("sound found in the shared folder", interview["media"] == "/assets/media/objects/interview.mp3", interview["media"].inspect)
  letter, = front("objects/letter/index.md")
  check("pdf found beside the page", letter["media"] == "media/letter.pdf", letter["media"].inspect)
  film, = front("objects/film/index.md")
  check("wrong capitals are not accepted", film["media"].nil?, film["media"].inspect)
  check("wrong capitals are explained", out.include?('There is a file called "film.mp4"'), out)
  check("mov is turned away with advice", out.include?("Export a .mov video as MP4 first"), out)
  check("missing media file reported", out.include?('there is no media file called "tape.mp3"'), out)
  check("picture in the media column", out.include?("Pictures go in the Image column"), out)
  check("recording in the picture column", out.include?("Sound, video and PDFs go in a Media column"), out)
  plain, = front("objects/plain/index.md")
  check("no caption without media", plain["media-caption"].nil? && plain["media"].nil?, plain.inspect)
  check("nothing was downloaded or moved", Dir.glob("{assets,objects}/**/*.{mp3,pdf,mp4}").sort == before_media)
  out2, = run_import("sheet.csv")
  check("media second run changes nothing", out2.include?("9 pages already up to date"), out2)
  File.write("objects/letter/index.md", File.read("objects/letter/index.md") + "\nWhat the letter says.\n")
  File.write("sheet.csv", File.read("sheet.csv").sub("letter.pdf,The letter as a scan", ","))
  run_import("sheet.csv")
  letter2, body2 = front("objects/letter/index.md")
  check("media line leaves when the cell is emptied", letter2["media"].nil? && letter2["media-caption"].nil?, letter2.inspect)
  check("writing kept when media leaves", body2.include?("What the letter says."), body2)
  check("the file itself is left in place", File.file?("objects/letter/media/letter.pdf"))
end

puts "#{$passes} passed, #{$fails} failed (#{RUBY_VERSION})"
exit($fails.zero? ? 0 : 1)
