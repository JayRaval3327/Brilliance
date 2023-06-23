// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import Combine

public struct CalendarView: View {

    static var dayFormatter: DateFormatter?

    let todayBtnTitle: String
    let daysInWeek = 7
    var calendarStartDate: Date?
    var calendarEndDate: Date?
    var activeDateStart: Date?
    var activeDateEnd: Date?
    var onDateSelected: (Date) -> Void
    var auxActiveDates: [Date] = []

    @State var activeDates: [Date] = []
    @State var selectedDate = Date()
    @State var slideOffset: CGSize = .zero
    @State var currentIndex: Int = 2
    @State var months: [[Date]] = []
    @State var auxMonths: [[Date]] = []
    @Binding public var isWeek: Bool
    @Environment(\.calendar) var calendar

    /// Create new Calendar with specifc active days
    /// - Parameters:
    ///   - todayBtnTitle: The title of today button
    ///   - isWeek: Decide how to display the calendar
    ///   - calendarStartDate: The starting date of days in calendar. If `nil` the calendar will be infinite to the begining
    ///   - calendarEndDate: The ending date of days in calendar.  If `nil` the calendar will be infinite to the ending
    ///   - activeDates: The list of days should be active
    ///   - onDateSelected: return the selected Date.
    public init(todayBtnTitle: String = "Today",
                isWeek: Binding<Bool>,
                calendarStartDate: Date? = nil,
                calendarEndDate: Date? = nil,
                activeDates: [Date] = [],
                onDateSelected: @escaping (Date) -> Void) {
        self.todayBtnTitle = todayBtnTitle
        self._isWeek = isWeek
        self.calendarStartDate = calendarStartDate
        self.calendarEndDate = calendarEndDate
        self.activeDateStart = nil
        self.activeDateEnd = nil
        self.auxActiveDates = activeDates
        self.onDateSelected = onDateSelected
    }
    /// Create new Calendar with interval of active days.
    /// - Parameters:
    ///   - todayBtnTitle: The title of today button
    ///   - isWeek: Decide how to display the calendar
    ///   - calendarStartDate: The starting date of days in calendar. If `nil` the calendar will be infinite to the begining
    ///   - calendarEndDate: The ending date of days in calendar.  If `nil` the calendar will be infinite to the ending
    ///   - activeDateStart: The First date should be active
    ///   - activeDateEnd: The last date should be active
    ///   - onDateSelected: return the selected Date.
    public init(todayBtnTitle: String = "Today",
                isWeek: Binding<Bool>,
                calendarStartDate: Date? = nil,
                calendarEndDate: Date? = nil,
                activeDateStart: Date,
                activeDateEnd: Date,
                onDateSelected: @escaping (Date) -> Void) {
        self.todayBtnTitle = todayBtnTitle
        self._isWeek = isWeek
        self.calendarStartDate = calendarStartDate
        self.calendarEndDate = calendarEndDate
        self.activeDateStart = activeDateStart
        self.activeDateEnd = activeDateEnd
        self.onDateSelected = onDateSelected
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "calendar", variant: self.isWeek ? "week" : nil)) {
            VStack {
                CalendarToolbar(isWeek: self.$isWeek,
                                todayButtonTitle: self.todayBtnTitle,
                                selectedMonth: self.currentMonthFromIndex(index: self.currentIndex),
                                onPreviousTapped: { withAnimation(.easeOut) { self.previousWeekOrMonth() } },
                                onNextTapped: { withAnimation(.easeOut) { self.nextWeekOrMonth() } },
                                onTodayTapped: { withAnimation(.easeOut) { self.scrollToDate(date: Date()) } })
                WeekdayView()
                Divider()
                buildMainView()
            }
            .style("background")
        }.onChange(of: self.isWeek, perform: { _ in
            withAnimation {
                self.splitOrArange()
            }
        })
    }
}
#if DEBUG
struct CalendarView_Previews: PreviewProvider {
    static var previews: some View {
        CalendarView(isWeek: .constant(false),
                     activeDateStart: Date().startOfMonth(),
                     activeDateEnd: Date().endOfMonth(),
                     onDateSelected: { _ in
        })
        .environment(\.calendar, Calendar.current)
        .environmentObject(Stylist.create())
    }
}
#endif
