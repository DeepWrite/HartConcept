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
      page.content = reading(File.read(source), entry)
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

  def reading(markdown, entry)
    text = markdown.split(/^---[ \t]*$/, 3).fetch(2)
    chapter = %w[I II III IV V VI VII VIII IX X][entry["number"] - 1]
    label = chapter ? "CHAPTER #{chapter}" : "POSTSCRIPT"
    main, notes = text.split(/^## #{label} NOTES[ \t]*$/, 2)
    raise "Missing #{label} notes" unless notes && main.lstrip.start_with?("# **")
    hart, third = notes.split(/^## #{label} 3rd ed\. NOTES[ \t]*$/, 2)
    raise "Missing #{label} third-edition notes" unless third
    green, footnotes = third.split(/^## FOOTNOTES #{label}[ \t]*$/, 2)
    # The first file also carries the book-wide introductions to both sets of notes.
    if entry["number"] == 1
      main = main.split(/^# NOTES$/, 2).first
      green = green.split(/(?=^\*Pages\* 3–4\.)/, 2).fetch(1)
    end
    title = chapter ? "Notes · H. L. A. Hart" : "Postscript · Alternative beginning to Section 6"
    parts = [body(main, entry),
             "## #{title} {#notes}", linked_notes(hart, "notes", entry),
             "## Notes to the Third Edition · Leslie Green {#green-notes}", linked_notes(green, "green-notes", entry),
             footnotes.to_s.strip]
    # The Postscript also defines two footnotes inside its endnote.
    output = parts.join("\n\n")
    refs = output.scan(/\[\^(\d+(?:-\d+)?)\](?!:)/).flatten.uniq
    defs = output.scan(/^\[\^(\d+(?:-\d+)?)\]:/).flatten
    raise "Incomplete footnotes for #{label}" unless refs.sort == defs.sort
    output
  end

  def linked_notes(text, group, entry)
    raise "Empty #{group}" if text.strip.empty?
    seen = Hash.new(0)
    text.strip.gsub(/^(?:\*Pages?\*|Pages?) (\d+)(?:[–-]\d+)?\./) do |label|
      page = Regexp.last_match(1)
      raise "Unexpected note page #{page}" unless (entry["first"]..entry["last"]).cover?(page.to_i)
      seen[page] += 1
      suffix = seen[page] > 1 ? "-#{seen[page]}" : ""
      "[#{label}](#p#{page}){: .note-page ##{group}-p#{page}#{suffix}}"
    end
  end

  def body(main, entry)
    folios = (entry["first"]..entry["last"]).to_a
    folios.shift unless entry["number"] == 11 # Only the Postscript marks its opening folio.
    main = main.gsub(/\*\*\(p\. (\d+)\)\*\*/) do
      page = Regexp.last_match(1)
      raise "Unexpected folio #{page}" unless folios.shift == page.to_i
      %(<span class="original-page" id="p#{page}">(p. #{page})</span>)
    end
    raise "Missing folios" unless folios.empty?
    main.sub!(/^## \*\*3\. THE NATURE OF RULES\*\*$/, '\\0 {#section-3}') if entry["number"] == 11
    main.rstrip
  end
end
