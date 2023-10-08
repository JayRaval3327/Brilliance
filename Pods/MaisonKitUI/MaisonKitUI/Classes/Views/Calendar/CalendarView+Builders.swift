// Copyright © 2023 LVMH. All rights reserved.
import SwiftUI

extension CalendarView {

    func buildMainView() -> some View {
        ZStack {
            self.buildWeekCalendar()
            self.buildMonthCalendar()
        }
        .onAppear {
            self.initialiseData()
        }
    }

    @ViewBuilder
    private func buildWeekCalendar() -> some View {
        self.tabView(for: self.weeks, selection: self.$currentIndexWeek, height: self.$weekHeight, opacity: self.isWeek ? 1 : 0)
    }

    @ViewBuilder
    private func buildMonthCalendar() -> some View {
        self.tabView(for: self.months, selection: self.$currentIndex, height: self.$monthHeight, opacity: self.isWeek ? 0 : 1)
    }

    @ViewBuilder
    private func tabView(for dates: [[Date]], selection: Binding<Int>, height: Binding<CGFloat>, opacity: CGFloat) -> some View {
        HeightPreservingTabView(selection: selection, height: height) {
            ForEach(dates.indices, id: \.self) { index in
                VStack {
                    LazyVGrid(columns: Array(repeating: GridItem(.adaptive(minimum: 49), alignment: .top), count: self.calendar.weekdaySymbols.count)) {
                        ForEach(dates[index], id: \.self) { date in
                            if self.isDateActive(date) {
                                Button {
                                    self.selectedDate = date
                                } label: {
                                    CalendarDay(day: CalendarView.dayFormatter?.string(from: date) ?? "",
                                                numberOfIndicators: self.activityForDate(date),
                                                variant: self.calendar.isDate(date, inSameDayAs: selectedDate) ? .selected
                                                : self.calendar.isDateInToday(date) ? .highlighted
                                                : nil)
                                }
                            } else {
                                CalendarDay(day: CalendarView.dayFormatter?.string(from: date) ?? "",
                                            numberOfIndicators: self.activityForDate(date),
                                            variant: .disabled)
                            }
                        }
                    }
                    Spacer()
                }
                .tag(index)
            }
        }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        .opacity(opacity)
    }

    func initialiseData() {
        if CalendarView.dayFormatter == nil {
            CalendarView.dayFormatter = DateFormatter(dateFormat: "d", calendar: self.calendar)
        }

        self.currentIndex = 0
        self.currentIndexWeek = 0
        self.months = self.makeDaysList()
        self.weeks = self.makeWeekDaysList()
        self.scrollToDate(date: self.selectedDate)
    }
}
