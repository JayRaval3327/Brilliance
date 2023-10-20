// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import Combine

public struct CalendarView: View {

    // Represents the number of dates should be displayed in 1 page.
    let nbrDays = 42 // 6 weeks
    static var dayFormatter: DateFormatter?

    // The title of the today button in the toolbar
    private let todayButtonTitle: String
    // Whether or not we should show a divider between the names of the days and the dates
    private let showDivider: Bool
    // A closure that is invoked with each date in the dateInterval to decide if it should
    // be active or not
    let isDateActive: (Date) -> Bool
    // A closure that given a date will return a number of activity indicators to show for that date.
    let activityForDate: (Date) -> UInt

    // The date selected in the calendar
    @Binding var selectedDate: Date
    // Whether the calendar is shown in week-mode or not
    @Binding var isWeek: Bool
    // The date interval that dates should be available from
    @Binding var dateInterval: DateInterval

    // Month view
    // The current page of the tab view that controls the scrolling
    // in monthly mode
    @State var currentIndex: Int = 0
    // The two-dimentional array of pages filled with dates for monthly views
    @State var months: [[Date]] = []
    // The height of the monthly view
    @State var monthHeight: CGFloat = 1

    // Week view
    // The current page of the tab view that controls the horizontal
    // scrolling in weekly view
    @State var currentIndexWeek: Int = 0
    // The two-dimensional array of pages that fill the weekly view
    @State var weeks: [[Date]] = []
    // The height of the weekly mode view
    @State var weekHeight: CGFloat = 1

    @Environment(\.calendar) var calendar

    /// Create new Calendar with specifc active days
    /// - Parameters:
    ///   - todayButtonTitle: The title of the "today" button in the toolbar. You should use a localised string for this value.
    ///   - isWeek: Whether the calendar will be shown in weekly or monthly view.
    ///   - dateInterval: The interval of dates that should be displayed in the calendar
    ///   - isDateActive: A closure to indicate whether a date should be active or not
    ///   - activityForDate: A closure that given a date will return a number of activity indicators to show for that date. Defaults to a closure that returns `0`.
    ///   - selectedDate: The date should be displayed as selected.
    ///   - showDivider: decide when ever we have to dispaly the divider betweend weekdays and the dates. Defaults to `true`.
    public init(todayButtonTitle: String,
                isWeek: Binding<Bool>,
                dateInterval: Binding<DateInterval>,
                isDateActive: @escaping (Date) -> Bool = { _ in return true },
                activityForDate: @escaping (Date) -> UInt = { _ in return 0 },
                selectedDate: Binding<Date>,
                showDivider: Bool = true) {
        self.todayButtonTitle = todayButtonTitle
        self._isWeek = isWeek
        self._dateInterval = dateInterval
        self.isDateActive = isDateActive
        self.activityForDate = activityForDate
        self._selectedDate = selectedDate
        self.showDivider = showDivider
    }

    @ViewBuilder
    private var toolbar: some View {
        CalendarToolbar(isWeek: self.$isWeek,
                        todayButtonTitle: self.todayButtonTitle,
                        selectedMonth: self.currentMonthFromIndex(index: self.isWeek ? self.currentIndexWeek : self.currentIndex),
                        onPreviousTapped: { withAnimation(.easeOut) { self.previousWeekOrMonth() } },
                        onNextTapped: { withAnimation(.easeOut) { self.nextWeekOrMonth() } },
                        onTodayTapped: { self.selectedDate = .now  })
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "calendar",
                                                            variant: self.isWeek ? "week" : nil)) {
            VStack(spacing: 2) {
                self.toolbar
                WeekdayView()
                Divider()
                    .opacity(self.showDivider ? 1 : 0)
                self.buildMainView()
                    .frame(height: self.isWeek ? self.weekHeight : self.monthHeight)
                    .clipped()
            }
            .style("background")
        }
        .onChange(of: self.selectedDate, perform: { newValue in
            withAnimation(.easeOut) {
                self.scrollToDate(date: newValue)
            }
        })
        .onChange(of: self.dateInterval, perform: { _ in
            self.initialiseData()
        })
        // We have to keep both indexes in sync.
        // When currentIndex changes, we want to get the month of it and set the
        // currentIndexWeek to either the first week of the month *or* the
        // if the current month has the selected date in it, to that
        //
        // When currentIndexWeek changes we want to keep currentIndex in sync.
        // We want currentIndex to be the same month as the first day of the week
        // in currentIndexWeek
        .onChange(of: self.isWeek, perform: { isWeek in
            // We do not want to animate this change
            withAnimation(nil, {
                if !isWeek {
                    let week = self.weeks[self.currentIndexWeek]
                    guard let date = week.first, let index = self.months.lastIndex(where: { $0.contains(date) }) else { return }
                    self.currentIndex = index
                } else {
                    let month = self.months[self.currentIndex]
                    let midnight = self.calendar.midnightDate(date: self.selectedDate)
                    if month.contains(midnight), let index = self.weeks.firstIndex(where: { $0.contains(midnight) }) {
                        self.currentIndexWeek = index
                    } else if let firstDate = month.first, let index = self.weeks.firstIndex(where: { $0.contains(firstDate) }) {
                        self.currentIndexWeek = index
                    }
                }
            })
        })
    }
}

#if DEBUG
struct CalendarView_Previews: PreviewProvider {
    static var previews: some View {
        CalendarView(todayButtonTitle: "Today",
                     isWeek: .constant(false),
                     dateInterval: .constant(DateInterval(start: Calendar.current.startOfMonth(for: .now),
                                                          end: Calendar.current.endOfMonth(for: .now))),
                     activityForDate: { _ in UInt.random(in: 0...3) },
                     selectedDate: .constant(Date()))
        .environment(\.calendar, Calendar.current)
        .environmentObject(Stylist.create())
    }
}
#endif
