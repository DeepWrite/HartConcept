# frozen_string_literal: true

module ReadingWindow
  # Fixed third-edition body folios. The last unit is the two Postscript meetings.
  FOLIOS = [1..17, 18..25, 26..49, 50..78, 79..99, 100..123, 124..154,
            155..184, 185..212, 213..237, 238..276].freeze
  # Printed folios in the 2012 edition. Adjacent chapters often share a notes page.
  NOTES = [277..280, 280..283, 283..287, 287..290, 290..292, 292..297,
           297..299, 299..302, 302..304, 304..306, 306..307].freeze
  GREEN = [309..311, 311..312, 312..313, 313..314, 314..315, 316..318,
           318..320, 320..322, 322..324, 324..325, 325..325].freeze
  PAGE_LIMIT = 333 / 5 # Course setting, in whole printed pages.
  module_function

  def page_count(units)
    units.flat_map do |n|
      [FOLIOS, NOTES, GREEN].flat_map { |ranges| ranges.fetch(n - 1).to_a }
    end.uniq.size
  end

  def span(range)
    range.first == range.last ? range.first.to_s : "#{range.first}~#{range.last}"
  end

  def meeting(row, hour)
    month, day = row.fetch("date").split.first.split("/").map(&:to_i)
    raise "Unexpected winter date" unless [12, 1].include?(month)
    Time.new(month == 12 ? 2026 : 2027, month, day, hour, 0, 0, "+09:00")
  end

  def current(schedule, now = Time.now)
    return [] if now < meeting(schedule.first, 0)

    sessions = schedule.select { |row| row["chapter"] || row["postscript"] }
    raise "Check winter reading order" unless sessions.map { |r| r["chapter"] } == (1..10).to_a + [nil, nil]
    dates = sessions.map { |row| meeting(row, 12) }
    raise "Check winter reading dates" unless dates == dates.sort.uniq
    sessions.each_slice(2) do |pair|
      closes = meeting(pair.last, 12)
      next if now >= closes
      units = pair.first["postscript"] ? [11] : pair.map { |row| row.fetch("chapter") }
      # Keep the existing simultaneous limit. Split only an oversized pair
      # at its first meeting instead of dropping either set of notes.
      if units.size == 2 && page_count(units) > PAGE_LIMIT
        first_close = meeting(pair.first, 12)
        if now < first_close
          units = [units.first]
          closes = first_close
        else
          units = [units.last]
        end
      end
      raise "Check reading size" if page_count(units) > PAGE_LIMIT
      return units.map do |n|
        row = pair.find { |r| r["chapter"] == n }
        range = FOLIOS.fetch(n - 1)
        slug = row ? format("chapter_%02d", n) : "POSTSCRIPT"
        {
          "number" => n, "title" => row ? row["title"] : "후기",
          "label" => row ? "제#{n}장" : "후기", "url" => "/book-original/#{slug}/",
          "pages" => row ? row["pages"] : "#{pair.first['pages'].to_i}~#{pair.last['pages'].split('~').last}",
          "guide" => row ? row["path"] : "/reading-guides/#postscript",
          "corrections" => row ? "ch#{n}" : "postscript",
          "first" => range.first, "last" => range.last,
          "notes_title" => row ? "하트 미주" : "후기 제6절 대안 원고",
          "notes_pages" => span(NOTES.fetch(n - 1)),
          "green_pages" => span(GREEN.fetch(n - 1)),
          "until" => "#{closes.month}월 #{closes.day}일 낮 12시"
        }
      end
    end
    []
  end
end
