source "https://rubygems.org"

# Everything a Xanthan site needs in order to build, at the versions GitHub
# Pages itself uses (https://pages.github.com/versions/). GitHub builds your
# published site with its own copies and never reads this file; it is here so
# a preview on your own computer comes out the same.
#
# Keep the list short. Every gem named here is one more thing that can fail to
# install on somebody's computer.

gem "jekyll", "3.10.0"
gem "kramdown", "2.4.0"
gem "kramdown-parser-gfm", "1.1.0"

# GitHub Pages switches these on for every site without being asked. Each is a
# few lines of Ruby with no dependencies of its own. They are listed so that a
# local preview treats your pages the way GitHub will.
group :jekyll_plugins do
  gem "jekyll-default-layout", "0.1.5"
  gem "jekyll-optional-front-matter", "0.3.2"
  gem "jekyll-readme-index", "0.3.0"
  gem "jekyll-relative-links", "0.6.1"
  gem "jekyll-titles-from-headings", "0.5.3"
end

# Jekyll 3 uses these two without declaring them, and Ruby stopped including
# them automatically in version 3.4.
gem "base64"
gem "bigdecimal"

# Ruby 3.3 prints a warning on every start unless this one is listed. Nothing
# in a Xanthan site uses it; newer Rubies do not ask for it.
gem "ostruct"
