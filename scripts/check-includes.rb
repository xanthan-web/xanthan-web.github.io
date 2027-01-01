#!/usr/bin/env ruby
# frozen_string_literal: true

# Checks that the components in _includes/ and the pages that use them agree.
#
#   ruby scripts/check-includes.rb                 check this repository
#   ruby scripts/check-includes.rb --starters DIR  also check copies of the five
#                                                  starters, each in a folder of
#                                                  DIR named as the sync names it
#
# It looks for:
#   1. Pages and guides that pass a setting the component ignores, or name a
#      component that does not exist. Code samples in the guides count.
#   2. Settings a component reads and its comment block leaves out, and settings
#      the comment lists and the component never reads.
#   3. Components that no guide mentions.
#   4. Settings tables in the guides that list something the component ignores.
#      And settings of a component that its Component Library entry leaves out.
#   5. Picture descriptions a quotation mark could cut short, and "missing
#      picture" warnings that can never appear.
#   6. With --starters: the same first check on each starter's own pages, and
#      whether scripts/sync-core-files.sh would change anything there.
#
# It reads text and does not build the site, so it cannot see how a page looks.
#
# Ends with 0 if all is well and 3 if something needs a look. (1 is what Ruby
# gives when a script breaks.) It changes nothing, apart from trying the sync on
# a temporary copy of each starter.
#
# .github/workflows/check-includes.yml runs it. Standard library only.

require "fileutils"
require "open3"
require "set"
require "tmpdir"

ROOT = File.expand_path("..", __dir__)
STARTERS = %w[portfolio scrollstory class-project object-collection museum-exhibit].freeze

# Used by layouts and by other components, never placed by hand, so no guide
# needs to mention them. Pages may still not pass them settings they ignore.
INTERNAL = %r{\A(helpers/|html/|google_analytics|maps/map-(assets|config)|museum/footer|
  layout/(footer|profile-rail)|nav/(nav-|skip-link))}x.freeze

# Settings the Component Library leaves out on purpose
UNLISTED = {
  "layout/page-header.html" => :all, # set in the page's front matter, as its entry explains
  "images/juxtapose.html" => %w[data-label data-credit], # they show nothing at present
  "nav/map.html" => %w[start_coords] # an old name for start-coords
}.freeze
# An entry that sends the reader to another entry for the rest of its settings
SEE_ALSO = { "maps/story-map.html" => "maps/figure-map.html" }.freeze

COMMENT = /\{%-?\s*comment\s*-?%\}(.*?)\{%-?\s*endcomment\s*-?%\}/m.freeze
CALL = %r{\{%-?\s*include\s+([\w./-]+\.html)((?:"[^"]*"|'[^']*'|[^"'%]|%(?!\}))*)%\}}m.freeze
SETTING = /([\w-]+)\s*=\s*(?:"[^"]*"|'[^']*'|[^\s"']+)/m.freeze

def read(path)
  File.read(path, encoding: "UTF-8").scrub
end

# Pages, components and layouts, but not anything built, hidden or downloaded
def pages(root)
  Dir.glob("#{root}/**/*.{md,html}").reject { |f| f.sub(root, "") =~ %r{/(_site|vendor|node_modules)/} }.sort
end

def line_of(text, offset)
  text[0...offset].count("\n") + 1
end

# Quoted values may hold escaped quotation marks; the settings start after them
def plain_quotes(text)
  text.gsub(/\\["']/, "  ")
end

COMPONENTS = Dir.glob("#{ROOT}/_includes/**/*.html").sort.to_h do |file|
  text = read(file)
  body = text.gsub(COMMENT, "")
  [file.sub("#{ROOT}/_includes/", ""),
   { body: body,
     notes: (text.scan(COMMENT).flatten << text[/\A\s*<!--(.*?)-->/m].to_s).join("\n"),
     reads: body.scan(/\binclude(?:\.|\[["'])([\w-]+)/).flatten.to_set,
     # Settings, and the fields of any list it is given (item.title, step.area)
     fields: body.scan(/(?:\.|\[["'])([a-z][\w-]*)|\b(?:sort|map|where):\s*"([\w-]+)"/).flatten.compact.to_set }]
end

def check_calls(root, files)
  files.flat_map do |file|
    text = plain_quotes(read(file))
    # What a comment block shows is an example, and worth checking too
    text.to_enum(:scan, CALL).flat_map do
      match = Regexp.last_match
      where = "`#{file.sub("#{root}/", "")}` line #{line_of(text, match.begin(0))}"
      component = COMPONENTS[match[1]]
      next ["#{where} uses `#{match[1]}`, which does not exist"] unless component

      ignored = match[2].scan(SETTING).flatten.uniq.reject { |s| component[:reads].include?(s) }
      ignored.map { |s| "#{where} gives `#{match[1]}` the setting `#{s}`, which it ignores" }
    end
  end
end

def check_comments
  COMPONENTS.flat_map do |name, c|
    next ["`#{name}` has no comment block saying what it does"] if c[:notes].strip.empty?

    missing = c[:reads].reject { |s| c[:notes] =~ /(?<![\w-])#{Regexp.escape(s)}(?![\w-])/ }
    listed = c[:notes].scan(/^\s*- ([\w-]+):\s/).flatten
    missing.map { |s| "`#{name}` reads `#{s}`, and its comment block does not mention it" } +
      listed.reject { |s| c[:fields].include?(s) }.map { |s| "`#{name}` lists `#{s}` in its comment block and never reads it" }
  end
end

def guides
  @guides ||= Dir.glob("#{ROOT}/docs/**/*.md").sort.to_h { |f| [f.sub("#{ROOT}/", ""), read(f)] }
end

def check_mentions
  COMPONENTS.keys.reject { |n| n =~ INTERNAL || COMPONENTS[n][:notes] =~ /\A\s*Old name for/ || guides.values.any? { |t| t.include?(n) } }
            .map { |n| "No guide mentions `#{n}`" }
end

# A settings table describes the components used under the same heading. Outside
# the Component Library, where a page has one subject, any component used on the
# page will do. A component that is only mentioned does not count.
def check_tables
  used = ->(t) { t.scan(CALL).map(&:first).uniq.select { |n| COMPONENTS.key?(n) } }
  guides.flat_map do |file, text|
    # A heading inside a code sample is not a heading
    whole = plain_quotes(text).gsub(/^```.*?^```/m) { |code| code.gsub(/^#/, " ") }
    page = file.end_with?("component-library.md") ? [] : used.call(whole)
    whole.split(/^(?=\#{2,3} )/).flat_map do |section|
      here = used.call(section) | page
      next [] if here.empty?

      fields = here.map { |n| COMPONENTS[n][:fields] }.reduce(:|)
      section.scan(/^\| (?:Parameter|Setting) .*\n\|[-| :]+\n((?:\|.*\n?)+)/).flatten.flat_map do |rows|
        settings = rows.lines.flat_map { |row| row.split("|")[1].to_s.scan(/`([\w-]+)`/).flatten }
        settings.uniq.reject { |s| fields.include?(s) }
                .map { |s| "`#{file}` has `#{s}` in a settings table, and nothing used there reads it" }
      end
    end
  end
end

# Every setting of a component with an entry of its own in the Component Library
# should be named there, in backticks. Components without an entry are skipped.
def check_library
  text = plain_quotes(guides.fetch("docs/reference/component-library.md"))
  entries = text.gsub(/^```.*?^```/m, "").split(/^(?=## )/)
  entry = ->(name) { entries.find { |e| e[/^\*\*Files?:\*\* .*/].to_s.include?("`#{name}`") } }
  COMPONENTS.flat_map do |name, c|
    next [] if UNLISTED[name] == :all || entry.call(name).nil?

    words = [name, SEE_ALSO[name]].compact.map { |n| entry.call(n).to_s }.join
    (c[:reads].to_a - UNLISTED.fetch(name, [])).reject { |s| words.include?("`#{s}`") }
                                               .map { |s| "`#{name}` takes `#{s}`, and its Component Library entry leaves it out" }
  end
end

def check_code
  COMPONENTS.flat_map do |name, c|
    alts = c[:body].scan(/\balt="(\{\{.*?\}\})"/m).flatten.reject { |v| v =~ /\|\s*escape(_once)?\s*\}\}\z/ }
    trimmed = c[:body].scan(/assign (\w+) = \1 \| strip\s*%\}/).flatten.uniq
    never = trimmed.select { |v| c[:body] =~ /\{%-?\s*(?:els)?if\s+(?:[^%]*\band\s+)?#{v}\s*(?:-?%\}|and\b|or\b)/ }
    alts.map { |v| "`#{name}` has `alt=\"#{v}\"` without `escape`, so a quotation mark would cut it short" } +
      never.map { |v| "`#{name}` tests `#{v}` on its own. An empty path counts as true, so its warning can never appear; add `!= ''`" }
  end
end

def check_starter(name, dir)
  return ["No copy of #{name} was found, so it was not checked"] unless File.directory?(dir)

  # Shared files are checked here in core; in a starter only its own pages are
  own = pages(dir).reject { |f| f.sub("#{dir}/", "") =~ %r{\A(_includes|_layouts|docs|scrollstories|assets)/} }
  found = check_calls(dir, own).map { |line| "#{name}: #{line}" }

  Dir.mktmpdir do |tmp|
    copy = "#{tmp}/starter"
    FileUtils.cp_r(dir, copy)
    out, status = Open3.capture2e("bash", "#{ROOT}/scripts/sync-core-files.sh", ROOT, copy, name)
    if status.success?
      changed, = Open3.capture2("git", "-C", copy, "status", "--porcelain", "--untracked-files=all")
      files = changed.lines.map { |l| l[3..-1].strip }.reject { |f| f =~ /\.DS_Store/ }
      unless files.empty?
        shown = files.first(8).map { |f| "`#{f}`" }.join(", ")
        more = files.size > 8 ? " and #{files.size - 8} more" : ""
        found << "#{name}: #{files.size} shared file(s) do not match core: #{shown}#{more}"
      end
    else
      found << "#{name}: the sync could not run. It said: #{out.lines.last.to_s.strip}"
    end
  end
  found
end

at = ARGV.index("--starters")
starters = at && File.expand_path(ARGV[at + 1] || abort("--starters needs a folder"))

report = {
  "Settings that do nothing, and missing components" => check_calls(ROOT, pages(ROOT)),
  "Settings tables in the guides" => check_tables,
  "Settings missing from the Component Library" => check_library,
  "Comment blocks" => check_comments,
  "Components no guide mentions" => check_mentions,
  "Descriptions and warnings" => check_code
}
report["Starters"] = STARTERS.flat_map { |n| check_starter(n, "#{starters}/#{n}") } if starters

total = report.values.map(&:size).sum
puts "# Components check", ""
puts "Read #{COMPONENTS.size} components and #{pages(ROOT).size} files#{starters ? ", and the five starters" : ""}.", ""
if total.zero?
  puts "Nothing needs attention."
else
  puts "#{total} thing#{total == 1 ? "" : "s"} to look at."
  report.each do |title, lines|
    next if lines.empty?

    puts "", "## #{title}", "", lines.uniq.map { |l| "- #{l}" }
  end
end
exit(total.zero? ? 0 : 3)
