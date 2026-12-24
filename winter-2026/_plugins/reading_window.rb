# frozen_string_literal: true

module ReadingWindow
  # Fixed third-edition body folios. The last unit is the two Postscript meetings.
  FOLIOS = [1..17, 18..25, 26..49, 50..78, 79..99, 100..123, 124..154,
            155..184, 185..212, 213..237, 238..276].freeze
  module_function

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
      # A simultaneous page-count limit, not a rights determination.
      raise "Check reading size" if units.sum { |n| FOLIOS.fetch(n - 1).size } * 5 > 333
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
          "until" => "#{closes.month}월 #{closes.day}일 낮 12시"
        }
      end
    end
    []
  end
end
