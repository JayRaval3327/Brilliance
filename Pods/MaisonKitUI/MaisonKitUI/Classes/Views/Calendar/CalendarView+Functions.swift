// Copyright © 2023 LVMH. All rights reserved.
import SwiftUI

extension CalendarView {
    func splitOrArange() {
        var newArray: [[Date]] = []
        if self.isWeek {
            let flattenArray = self.months.flatMap({$0})
            newArray = flattenArray.groupBy(itemsNbr: 7)
        } else {
            newArray = auxMonths
        }
        self.months = newArray
        self.scrollToDate(date: self.selectedDate)
    }

    func makeDays(end: Bool) -> [Date] {
        let dateIndex = end ? Int(months.last!.count / 2) : Int(months.first!.count / 2)
        let date = end ? months.last?[dateIndex] : months.first?[dateIndex]
        guard let date else { return [] }
        let unit: Calendar.Component = self.isWeek ? .weekOfYear : .month

        guard let newDate = calendar.date(byAdding: unit, value: end ? 1 : -1, to: date) else { return [] }
        guard let monthInterval = calendar.dateInterval(of: unit, for: newDate),
              let monthFirstWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.start),
              let monthLastWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.end - 1)
        else {
            return []
        }
        let dateInterval = DateInterval(start: isWeek ? monthInterval.start : monthFirstWeek.start,
                                        end: isWeek ? monthInterval.end : monthLastWeek.end)
        return calendar.generateDays(for: dateInterval)
    }

    func makeDaysList() -> [[Date]] {
        let currentDate = calendarStartDate ?? Date()
        var dateIntervals: [DateInterval] = []
        let year = calendar.component(.year, from: currentDate)
        var components = DateComponents()
        components.year = year
        guard let start = calendarStartDate ?? calendar.date(from: components),
              let end = calendarEndDate ?? calendar.date(byAdding: DateComponents(year: 2, month: 12), to: start)
        else {
            return []
        }
        let unit: Calendar.Component = self.isWeek ? .weekOfYear : .month

        var currentMonth = start
        while calendar.compare(currentMonth, to: end, toGranularity: .month) == .orderedAscending {
            guard let monthInterval = calendar.dateInterval(of: unit, for: currentMonth),
                  let monthFirstWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.start),
                  let monthLastWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.end)
            else {
                currentMonth = calendar.date(byAdding: unit, value: 1, to: currentMonth)!
                continue
            }
            dateIntervals.append(DateInterval(start: isWeek ? monthInterval.start : monthFirstWeek.start,
                                              end: isWeek ? monthInterval.end : monthLastWeek.end))
            currentMonth = calendar.date(byAdding: unit, value: 1, to: currentMonth)!
        }

        var days: [[Date]] = []
        for dateInterval in dateIntervals {
            let generatedDays = calendar.generateDays(for: dateInterval)
            days.append(generatedDays)
        }
        return days
    }

    func scrollToDate(date: Date) {
        guard let currentMonthIndex = months.firstIndex(where: { $0.contains(date.midnightDate(calendar: calendar)) }) else { return }
        self.currentIndex = currentMonthIndex
        self.selectedDate = date
    }

    func nextWeekOrMonth() {
        self.moveCalendar(amount: 1)
    }

    func previousWeekOrMonth() {
        self.moveCalendar(amount: -1)
    }

    func moveCalendar(amount: Int) {
        let unit: Calendar.Component = self.isWeek ?  .weekOfYear : .month
        guard let nextWeekOrMonth = self.calendar.date(byAdding: unit,
                                                       value: amount,
                                                       to: self.selectedDate) else { return }
        self.scrollToDate(date: nextWeekOrMonth)
    }

    func currentMonthFromIndex(index: Int) -> Date {
        guard index >= 0 && index < self.months.count else { return Date() }
        let dateIndex = Int(self.months[index].count / 2)
        return self.months[index][dateIndex]
    }
}

private extension Array {
    func groupBy(itemsNbr: Int) -> [[Element]] {
        let iterations = (count + itemsNbr - 1) / itemsNbr
        var result: [[Element]] = []
        for index in 0..<iterations {
            let startIndex = index * itemsNbr
            let endIndex = Swift.min(startIndex + itemsNbr, count)
            let subArray = Array(self[startIndex..<endIndex])
            result.append(subArray)
        }
        return result
    }
}
