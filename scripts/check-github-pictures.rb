#!/usr/bin/env ruby
# frozen_string_literal: true

# Checks whether the pictures of GitHub in the guides may be out of date.
#
#   ruby scripts/check-github-pictures.rb          check, and print a report
#   ruby scripts/check-github-pictures.rb --all    also print the list for
#                                                  comparing pictures by eye
#
# It looks at three things:
#   1. Every picture is listed in .github/github-pictures.yml, exists, and is
#      used in a guide.
#   2. GitHub's own help pages still use the wording they used when the
#      pictures were taken. If the wording has gone, a button may have moved.
#   3. Whether a semester is starting and nobody has compared them by eye.
#
# It cannot see the pictures' real subjects: most of those screens need someone
# to be signed in, and this script has no account. GitHub's help can also lag
# behind the screens. That is what the look by eye is for.
#
# Ends with 0 if all is well, 3 if something needs a look, and 2 if GitHub's
# help could not be reached. (1 is what Ruby gives when a script breaks.) It
# changes nothing.
#
# .github/workflows/check-github-pictures.yml runs it once a month.

require "cgi"
require "date"
require "net/http"
require "uri"
require "yaml"

ROOT = File.expand_path("..", __dir__)
LIST = ENV.fetch("PICTURE_LIST", File.join(ROOT, ".github/github-pictures.yml"))
PICTURES = "assets/images/site"
SITE = "https://xanthan-web.github.io"
HELP = "https://docs.github.com"
EDIT = "https://github.com/xanthan-web/xanthan-web.github.io/edit/main/.github/github-pictures.yml"
TODAY = ENV["PICTURE_TODAY"] ? Date.parse(ENV["PICTURE_TODAY"]) : Date.today
RECENT_DAYS = 60

# The text of a help page: [:ok, text], [:gone, reason] or [:unreachable, reason].
def help_page(path)
  uri = URI("#{HELP}/api/article/body?pathname=#{CGI.escape(path)}")
  reason = nil
  3.times do |attempt|
    sleep(attempt * 3)
    begin
      reply = Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 10, read_timeout: 20) do |http|
        http.get(uri.request_uri, "User-Agent" => "picture-check")
      end
      code = reply.code.to_i
      return [:ok, plain(reply.body)] if code == 200
      return [:gone, "that help page has moved or been removed"] if [301, 302, 307, 308, 404, 410].include?(code)

      reason = "GitHub answered #{code}"
    rescue StandardError => e
      reason = e.class.to_s
    end
  end
  [:unreachable, reason]
end

# Icons become their names, and bold marks and line breaks go, so that
# "click **Fork**" can be found by its words.
def plain(markdown)
  markdown.dup.force_encoding("UTF-8").scrub
          .gsub(/<svg[^>]*aria-label="([^"]*)".*?<\/svg>/m, ' \1 ')
          .gsub(/[*`]/, "").gsub("…", "...").gsub(/\s+/, " ")
end

def semester_look_due?(reviewed, months)
  starts = [TODAY.year - 1, TODAY.year].flat_map { |y| months.map { |m| Date.new(y, m, 1) } }
  latest = starts.select { |d| d <= TODAY }.max
  !latest.nil? && reviewed < latest && (TODAY - reviewed) > RECENT_DAYS
end

list = YAML.safe_load(File.read(LIST), permitted_classes: [Date])
pictures = list.fetch("pictures")
reviewed = list.fetch("reviewed")
reviewed = Date.parse(reviewed) unless reviewed.is_a?(Date)

problems = []
unreachable = []

# 1. The list, the files, and the guides agree.
listed = pictures.map { |p| p["file"] }
folders = listed.map { |f| File.dirname(f) }.uniq
on_disk = folders.flat_map { |d| Dir.glob(File.join(ROOT, PICTURES, d, "*.png")) }
                 .map { |f| f.delete_prefix(File.join(ROOT, PICTURES) + "/") }
guides = Dir.glob(File.join(ROOT, "docs/**/*.md")).map { |f| File.read(f, encoding: "UTF-8") }.join("\n")

(listed - on_disk).each { |f| problems << "`#{f}` is on the list, but the file is missing." }
(on_disk - listed).each { |f| problems << "`#{f}` is not on the list in `.github/github-pictures.yml`." }
(listed & on_disk).each { |f| problems << "`#{f}` is not used in any guide." unless guides.include?("#{PICTURES}/#{f}") }

# 2. GitHub's help still uses the same wording.
pages = pictures.map { |p| p["docs"] }.compact.uniq
texts = pages.map { |path| [path, Thread.new { help_page(path) }] }.to_h { |path, t| [path, t.value] }

pictures.each do |p|
  next unless p["docs"]

  state, text = texts[p["docs"]]
  link = "[GitHub's help](#{HELP}#{p['docs']})"
  case state
  when :gone then problems << "`#{p['file']}`: #{text}. Find its new address, and check the wording. (#{link})"
  when :unreachable then unreachable << "#{HELP}#{p['docs']} (#{text})"
  else
    gone = p["words"].reject { |w| text.include?(w) }
    next if gone.empty?

    names = gone.map { |w| "\"#{w}\"" }.join(" and ")
    problems << "`#{p['file']}`: #{link} no longer says #{names}. The button may have been renamed."
  end
end

# 3. A look by eye before each semester.
due = semester_look_due?(reviewed, list.fetch("review_months"))

puts "Last compared by eye: #{reviewed}.", ""
unless problems.empty?
  puts "### Worth checking", ""
  problems.each { |line| puts "- #{line}" }
  puts ""
end
unless unreachable.empty?
  puts "### Could not be read this time", ""
  unreachable.uniq.each { |line| puts "- #{line}" }
  puts ""
end
if due || ARGV.include?("--all")
  puts "### Compare by eye", ""
  puts "A semester is starting. " if due
  puts "Sign in to GitHub, open each screen, and see that the ringed part is still there and still says the same thing."
  puts "None of these needs you to create or send anything.", ""
  pictures.group_by { |p| p["guide"] }.each do |guide, group|
    puts "**[#{guide}](#{SITE}/#{guide})**", ""
    group.each { |p| puts "- [ ] [#{File.basename(p['file'], '.png')}](#{SITE}/#{PICTURES}/#{p['file']}): #{p['screen']}" }
    puts ""
  end
end

if problems.any? || due || ARGV.include?("--all")
  puts "To replace a picture, upload the new one under the same name. When you have finished, [change the `reviewed:` date](#{EDIT}) to today's, and close this issue.", ""
end
exit 3 if problems.any? || due
exit 2 if unreachable.any?
puts "Nothing needs a look. #{pictures.count { |p| p['docs'] }} of #{pictures.size} pictures were checked against GitHub's help; the rest can only be compared by eye."
