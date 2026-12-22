# Run on the same directory that Pages uploads, not just the navigation tree.
require "json"
require "uri"
require "yaml"

base = YAML.safe_load_file("_config.yml").fetch("baseurl")
paths = %w[
  / /syllabus/ /texts/ /reading-guides/ /discussion/ /ai-policy/
  /final-paper/ /archive/ /reading-guides/chapter-01-prep/
  /reading-guides/chapter-02-prep/ /reading-guides/chapter-03-prep/
]
assets = %w[
  course.css park.png nanum-myeongjo-LICENSE.txt
  nanum-myeongjo-korean-400-normal.woff2 nanum-myeongjo-korean-800-normal.woff2
  css/just-the-docs-light.css css/just-the-docs-dark.css
  css/just-the-docs-default.css css/just-the-docs-head-nav.css
  js/just-the-docs.js js/vendor/lunr.min.js js/search-data.json
]

Dir.chdir("_site") do
  allowed = paths.map { |path| "#{path.delete_prefix('/')}index.html" } + assets.map { |name| "assets/#{name}" }
  files = Dir.glob("**/*", File::FNM_DOTMATCH).reject { |f| File.directory?(f) && !File.symlink?(f) }
  abort "Unreviewed site files: #{files - allowed}" unless (files - allowed).empty?
  abort "Missing site files: #{allowed - files}" unless (allowed - files).empty?
  abort "Symlinks in site" if files.any? { |f| File.symlink?(f) }

  pages = paths.to_h { |path| [base + path, File.read("#{path.delete_prefix('/')}index.html")] }
  check_link = lambda do |from, link|
    path, fragment = link.split("#", 2)
    path = from if path.empty?
    html = pages.fetch(path) { abort "Unexpected link from #{from}: #{link}" }
    if fragment && !fragment.empty?
      id = URI::DEFAULT_PARSER.unescape(fragment)
      abort "Missing target: #{link}" unless html.include?(%Q(id="#{id}"))
    end
  end
  pages.each do |path, html|
    html.scan(/<a\b[^>]*\bhref="([^"]+)"/).flatten.each do |link|
      next if link == "https://myetl.snu.ac.kr/"
      check_link.call(path, link)
    end
  end
  docs = JSON.parse(File.read("assets/js/search-data.json")).values
  docs.each { |doc| check_link.call(nil, doc.fetch("url")) }
  indexed = docs.map { |doc| doc.fetch("url").split("#").first }.uniq
  abort "Unexpected search coverage" unless indexed.sort == (pages.keys - ["#{base}/archive/"]).sort
  puts "Winter course verified: #{pages.size} pages, #{assets.size} assets, #{docs.size} search entries"
end
