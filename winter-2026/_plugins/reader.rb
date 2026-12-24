# frozen_string_literal: true

require_relative "reading_window"

class WinterReader < Jekyll::Generator
  def generate(site)
    readings = ReadingWindow.current(site.data.fetch("schedule"), site.time)
    site.data["current_readings"] = readings
    return if readings.empty?

    add_page(site, "/book-original/", "제3판 원문 보기", "original-index",
             "nav_order" => 3.5, "short" => "제3판 원문")
    readings.each do |entry|
      n = entry.fetch("number")
      name = n == 11 ? "chapter_11-POSTSCRIPT.md" : "chapter_#{n}.md"
      source = File.expand_path("../OriginalText/CHAPTERS/#{name}", site.source)
      raise "Unexpected reader source" if File.symlink?(source)
      page = add_page(site, entry["url"], entry["title"], "original",
                      "parent" => "제3판 원문 보기", "reading" => entry)
      page.content = body(File.read(source), entry)
    end
  end

  private

  def add_page(site, url, title, layout, data)
    page = Jekyll::PageWithoutAFile.new(site, site.source, url.delete_prefix("/"), "index.md")
    page.data.merge!(data, "permalink" => url, "title" => title, "layout" => layout,
                     "search_exclude" => true, "render_with_liquid" => false)
    site.pages << page
    page
  end

  def body(markdown, entry)
    # Exclude the book's separate Notes and third-edition commentary. Keep only
    # footnote definitions actually called by the assigned body.
    text = markdown.split(/^---[ \t]*$/, 3).fetch(2)
    main, notes = text.split(/^##? (?:NOTES|(?:CHAPTER [IVX]+|POSTSCRIPT) NOTES)[ \t]*$/, 2)
    raise "Missing notes boundary" unless notes && main.lstrip.start_with?("# **")
    ids = main.scan(/\[\^(\d+)\]/).flatten.uniq
    defs = notes.lines.select { |line| line =~ /^\[\^(\d+)\]:/ && ids.include?(Regexp.last_match(1)) }
    raise "Incomplete footnotes" unless defs.length == ids.length

    folios = (entry["first"]..entry["last"]).to_a
    folios.shift unless entry["number"] == 11 # Only the Postscript marks its opening folio.
    main = main.gsub(/\*\*\(p\. (\d+)\)\*\*/) do
      page = Regexp.last_match(1)
      raise "Unexpected folio #{page}" unless folios.shift == page.to_i
      %(<span class="original-page" id="p#{page}">(p. #{page})</span>)
    end
    raise "Missing folios" unless folios.empty?
    main.sub!(/^## \*\*3\. THE NATURE OF RULES\*\*$/, '\\0 {#section-3}') if entry["number"] == 11
    main.rstrip + "\n\n" + defs.join("\n")
  end
end
