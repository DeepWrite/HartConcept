# Run on the same directory that Pages uploads, not just the navigation tree.
require "json"
require "uri"
require "yaml"
require_relative "../winter-2026/_plugins/reading_window"

base = YAML.safe_load_file("_config.yml").fetch("baseurl")
paths = %w[
  / /syllabus/ /texts/ /reading-guides/ /discussion/ /ai-policy/
  /final-paper/ /archive/
]
chapters = (1..10).to_a
guides = chapters.map { |n| format("/reading-guides/chapter-%02d-prep/", n) }
paths.concat(guides)
schedule = YAML.safe_load_file("winter-2026/_data/schedule.yml")
lessons = schedule.select { |row| row.key?("chapter") }
readers = ReadingWindow.current(schedule)
reader_paths = readers.map { |r| r["url"] }
reader_paths << "/book-original/" unless readers.empty?
paths.concat(reader_paths)
corrections = YAML.safe_load_file("winter-2026/_data/corrections.yml")
readings = YAML.safe_load_file("winter-2026/_data/readings.yml")
abort "Check chapter schedule" unless lessons.map { |row| row.values_at("chapter", "path") } == chapters.zip(guides)
abort "Check reading sheets" unless readings.map { |row| row.values_at("chapter", "sheet") } == [[5, 1], [6, 2], [7, 3], [9, 4]]
abort "Check correction chapters" unless corrections.map { |row| row["number"] } == chapters
corrections.zip(lessons).each do |chapter, lesson|
  first, last = lesson.fetch("pages").split("~").map(&:to_i)
  items = chapter.fetch("items")
  abort "Empty chapter corrections" if items.empty?
  abort "Out-of-order corrections" unless items.map { |i| i["page"].to_i } == items.map { |i| i["page"].to_i }.sort
  items.each do |item|
    abort "Incomplete correction in #{lesson['title']}" if item.values_at("page", "print", "read", "original", "source", "why").any? { |v| v.to_s.strip.empty? }
    abort "Unknown correction kind" unless [nil, "강의 지정어", "독해 주의"].include?(item["kind"])
    abort "Wrong chapter for page #{item['page']}" unless item["page"].to_s.split("~").all? { |p| (first..last).cover?(Integer(p)) }
  end
end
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
  timetable = pages.fetch("#{base}/")
  text_page = pages.fetch("#{base}/texts/")
  terms = corrections.sum { |chapter| chapter["items"].count { |item| item["kind"] == "강의 지정어" } }
  abort "Missing translation policy" unless text_page.include?('id="policy"')
  abort "Check course terms" unless terms.positive? && text_page.scan('class="course-term"').size == terms
  abort "Check extra reading count" unless timetable.scan('class="extra-reading"').size == readings.size
  # Current edition: page-labelled Hart notes, Green notes and footnotes.
  # The Postscript has one unpaginated Green note, checked by section below.
  counts = [[9, 6, 12], [4, 4, 1], [12, 5, 2], [11, 3, 8], [10, 4, 0],
            [14, 8, 0], [17, 8, 3], [15, 6, 2], [12, 8, 6], [17, 3, 1], [1, 0, 77]]
  readers.each do |item|
    path = base + item.fetch("url")
    html = pages.fetch(path)
    abort "Missing reader links: #{path}" unless [timetable, text_page, pages.fetch("#{base}/book-original/")].all? { |s| s.include?(path) }
    abort "Missing reader guard: #{path}" unless html.include?('content="noindex, noarchive, nosnippet"')
    folios = html.scan(/id="p(\d+)"/).flatten.map(&:to_i)
    abort "Check folios: #{path}" unless folios == (item["first"]..item["last"]).to_a
    abort "Unexpected reader content: #{path}" if html.match?(/3rd ed\. NOTES|CHAPTER [IVX]+ NOTES|POSTSCRIPT NOTES|\[\^\d/)
    %w[notes green-notes].each do |section|
      abort "Missing #{section}: #{path}" unless html.match?(%r{<h2 id="#{section}">[^<]+</h2>\s*<p>}) &&
        pages.fetch("#{base}/book-original/").include?(%Q(href="#{path}##{section}"))
    end
    anchors = html.scan(/id="((?:green-)?notes-p[\d-]+)"/).flatten
    found = [anchors.grep(/^notes-/).size, anchors.grep(/^green-/).size, html.scan(/<li id="fn:/).size]
    abort "Check notes: #{path} #{found}" unless anchors.uniq == anchors && found == counts.fetch(item["number"] - 1)
  end
  lessons.each do |lesson|
    number = lesson.fetch("chapter")
    guide = pages.fetch(base + lesson.fetch("path"))
    abort "Missing corrections link for #{number}" unless guide.include?(%Q(href="#{base}/texts/#ch#{number}"))
    reading = readings.find { |row| row["chapter"] == number }
    abort "Unexpected reading section for #{number}" unless guide.include?('id="reading"') == !reading.nil?
    next unless reading
    ["title", "span", "postscript"].each do |field|
      abort "Missing #{field} for #{number}" unless guide.include?(reading.fetch(field))
    end
    entry = timetable.split('class="lesson"').find { |block| block.include?("<span>#{lesson['date']}</span>") }
    link = %Q(href="#{base}#{lesson['path']}#reading"><strong>추가 강독</strong> · #{reading["author"]} · 공통 발췌본 #{reading["sheet"]}쪽)
    abort "Check reading link for #{number}" unless entry&.include?(link)
  end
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
  hidden = (reader_paths + ["/archive/"]).map { |path| base + path }
  abort "Unexpected search coverage" unless indexed.sort == (pages.keys - hidden).sort
  puts "Winter course verified: #{pages.size} pages, #{assets.size} assets, #{docs.size} search entries"
end
