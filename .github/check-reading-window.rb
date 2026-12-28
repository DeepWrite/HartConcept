# frozen_string_literal: true

require "yaml"
require_relative "../winter-2026/_plugins/reading_window"

schedule = YAML.safe_load_file("winter-2026/_data/schedule.yml")
sessions = schedule.select { |row| row["chapter"] || row["postscript"] }
# Just after each class. A single number is the next assignment, not the last one.
after = [[1, 2], [2, 3], [3, 4], [4, 5], [5, 6], [7], [8], [9], [9, 10], [11], [11], []]
abort "Unexpected number of meetings" unless sessions.size == after.size

check = lambda do |time, expected|
  entries = ReadingWindow.current(schedule, time.utc)
  units = entries.map { |item| item.fetch("number") }
  abort "Reading at #{time}: #{units}, expected #{expected}" unless units == expected
  abort "Reading exceeds course limit" if ReadingWindow.page_count(units) > 66
  next if entries.empty?

  last = units.last == 11 ? sessions.last : sessions.fetch(units.last - 1)
  month, day = last["date"].split.first.split("/").map(&:to_i)
  deadline = "#{month}월 #{day}일 낮 12시"
  abort "Wrong window end at #{time}" unless entries.all? { |e| e["until"] == deadline }
  if units.include?(11)
    pages = "#{sessions[-2]['pages'].split('~').first}~#{sessions.last['pages'].split('~').last}"
    abort "Incomplete Postscript" unless entries.last["pages"] == pages
  end
end

opens = ReadingWindow.meeting(schedule.first, 0)
check.call(opens - 1, [])
check.call(opens, [1, 2])
sessions.each_with_index do |row, index|
  # Noon in Seoul is 03:00 UTC, including the December/January rollover.
  month, day = row["date"].split.first.split("/").map(&:to_i)
  noon = Time.utc(month == 12 ? 2026 : 2027, month, day, 3)
  check.call(noon - 1, index.zero? ? [1, 2] : after[index - 1])
  check.call(noon, after[index])
end
check.call(ReadingWindow.meeting(schedule.last, 12), [])
puts "Winter reading windows verified: opening, #{sessions.size} classes, closure"
