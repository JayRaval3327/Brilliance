// Copyright © 2023 LVMH. All rights reserved.
import SwiftUI

extension CalendarView {

    func makeWeekDaysList() -> [[Date]] {
        return self.calendar.createCalendarViewWeekPages(start: self.dateInterval.start, end: self.dateInterval.end)
    }

    // Generates all days, divided in months.
    func makeDaysList() -> [[Date]] {
        return self.calendar.createCalendarViewMonthPages(start: self.dateInterval.start, end: self.dateInterval.end)
    }

    func scrollToDate(date: Date) {
        let midnight = self.calendar.midnightDate(date: date)
        // We do this because we don't want to scroll back a month when you select a date
        // at the beginning of the week. For example, if the 1st of the month is a Thursday and
        // you tap on the Tuesday of that week, we do not want to scroll back a month.
        let shouldScrollMonths = !self.isWeek && !self.months[self.currentIndex].contains(midnight)

        if let currentWeekIndex = self.weeks.firstIndex(where: { $0.contains(midnight) }) {
            self.currentIndexWeek = currentWeekIndex
        }

        if shouldScrollMonths, let currrentMonthIndex = self.months.firstIndex(where: { $0.contains(midnight) }) {
            self.currentIndex = currrentMonthIndex
        }
    }

    private func scrollToPage(pageIndex: Int) {
        let array = self.isWeek ? self.weeks : self.months
        if pageIndex >= 0 && array.count > pageIndex {
            if self.isWeek {
                self.currentIndexWeek = pageIndex
            } else {
                self.currentIndex = pageIndex
            }
        }
    }

    func nextWeekOrMonth() {
        self.moveCalendar(amount: 1)
    }

    func previousWeekOrMonth() {
        self.moveCalendar(amount: -1)
    }

    private func moveCalendar(amount: Int) {
        let index = self.isWeek ? self.currentIndexWeek : self.currentIndex
        self.scrollToPage(pageIndex: index + amount)
    }

    func currentMonthFromIndex(index: Int) -> Date {
        let array = self.isWeek ? self.weeks : self.months
        guard index >= 0 && index < array.count else { return Date() }
        if array[index].contains(self.selectedDate) {
            return self.selectedDate
        }
        let dateIndex = Int(array[index].count / 2)
        return array[index][dateIndex]
    }
}

private extension Array {
    func chunked(into size: Int) -> [[Element]] {
        return stride(from: 0, to: self.count, by: size).map {
            Array(self[$0 ..< Swift.min($0 + size, self.count)])
        }
    }
}

private extension Array where Element: Hashable {
    func unique() -> Self {
        return Array(Set(self))
    }
}
