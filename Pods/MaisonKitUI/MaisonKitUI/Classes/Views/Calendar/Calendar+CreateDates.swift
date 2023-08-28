// Copyright © 2023 LVMH. All rights reserved.

import Foundation

extension Calendar {

    func createCalendarViewMonthPages(start: Date, end: Date) -> [[Date]] {
        return self.generateCalendarPages(start: start,
                                          end: end,
                                          unit: .month,
                                          intervalGeneration: self.generateIntervalForMonths(currentDate:))
    }

    func createCalendarViewWeekPages(start: Date, end: Date) -> [[Date]] {
        self.generateCalendarPages(start: start,
                                   end: end,
                                   unit: .weekOfYear,
                                   intervalGeneration: self.generateIntervalForWeeks(currentDate:))
    }

    // Creates a 2-dimensional array of dates chunked by the parameter `calendarChunks`
    // The chunks of dates may have overlapping dates as the expected return is
    // for each page to have the first week of the month. For example, if a month starts
    // on a thursday we will see the last few dates of the previous month in the current month
    // If the end date is before the start date, this returns an empty array
    private func generateCalendarPages(start: Date,
                                       end: Date,
                                       unit: Calendar.Component,
                                       intervalGeneration: (Date) -> DateInterval?) -> [[Date]] {
        if end < start { return [] }
        var dateIntervals: [DateInterval] = []

        var currentDate = start
        var comparison = self.compare(currentDate, to: end, toGranularity: unit)

        if comparison == .orderedDescending {
            return []
        } else if comparison == .orderedSame {
            // Start and end in the same month, create only one page
            guard let interval = intervalGeneration(currentDate) else { return [] }
            dateIntervals.append(interval)
        } else {
            while comparison == .orderedAscending || comparison == .orderedSame {
                defer {
                    currentDate = self.date(byAdding: unit, value: 1, to: currentDate)!
                    comparison = self.compare(currentDate, to: end, toGranularity: unit)
                }

                guard let interval = intervalGeneration(currentDate) else { continue }

                dateIntervals.append(interval)
            }
        }

        return dateIntervals.map {
            self.generateDays(for: $0)
        }
    }

    private func generateIntervalForMonths(currentDate: Date) -> DateInterval? {
        guard let dateInterval = self.dateInterval(of: .month, for: currentDate),
              let firstWeek = self.dateInterval(of: .weekOfMonth, for: dateInterval.start) else {
            return nil
        }
        let endDate = self.date(byAdding: .day, value: 42, to: firstWeek.start)!
        let adjustedDateInterval = DateInterval(start: firstWeek.start, end: endDate)
        return adjustedDateInterval
    }

    private func generateIntervalForWeeks(currentDate: Date) -> DateInterval? {
        guard let week = self.dateInterval(of: .weekOfYear, for: currentDate) else {
            return nil
        }
        let endDate = self.date(byAdding: .weekOfYear, value: 1, to: week.start)!
        let adjustedDateInterval = DateInterval(start: week.start, end: endDate)
        return adjustedDateInterval
    }
}
