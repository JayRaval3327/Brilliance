// Copyright © 2023 LVMH. All rights reserved.
import SwiftUI

extension CalendarView {

    @ViewBuilder
    func buildMainView() -> some View {
        TabView(selection: $currentIndex) {
            ForEach(months.indices, id: \.self) { index in
                VStack {
                    LazyVGrid(columns: Array(repeating: GridItem(), count: self.calendar.weekdaySymbols.count)) {
                        ForEach(months[index], id: \.self) { date in
                            if activeDates.contains(date) {
                                Button {
                                    scrollToDate(date: date)
                                    self.onDateSelected(date)
                                } label: {
                                    CalendarDay(day: CalendarView.dayFormatter?.string(from: date) ?? "",
                                                variant: calendar.isDate(date, inSameDayAs: selectedDate) ? .selected
                                                : calendar.isDateInToday(date) ? .highlighted
                                                : nil)
                                }
                            } else {
                                CalendarDay(day: CalendarView.dayFormatter?.string(from: date) ?? "",
                                            variant: .disabled)
                            }
                        }
                    }
                    .frame(width: UIScreen.main.bounds.width)
                    Spacer()
                }.tag(index)
            }
        }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        .frame(height: self.isWeek ? 60 : 350)
        .animation(.easeIn, value: self.isWeek)
        .onChange(of: currentIndex, perform: { currentMonthIndex in
            generateNewMonths(currentMonthIndex: currentMonthIndex)
        })
        .onAppear {
            initialiseData()
        }
    }

    private func initialiseData() {
        if CalendarView.dayFormatter == nil {
            CalendarView.dayFormatter = DateFormatter(dateFormat: "d", calendar: calendar)
        }
        if let activeDateStart, let activeDateEnd {
            self.activeDates = calendar.generateDays(for: DateInterval(start: activeDateStart, end: activeDateEnd))
        } else {
            self.activeDates = auxActiveDates
        }
        if months.isEmpty {
            months = makeDaysList()
            auxMonths = months
        }
        scrollToDate(date: Date())
    }

    private func generateNewMonths(currentMonthIndex: Int) {
        if calendarEndDate == nil {
            if currentMonthIndex > months.count - 2 {
                months.append(makeDays(end: true))
                auxMonths = months
            }
        }
        if calendarStartDate == nil {
            if currentMonthIndex < 2 {
                months.insert(makeDays(end: false), at: 0)
                auxMonths = months
                currentIndex += 1
            }
        }
    }
}
