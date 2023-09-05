// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

struct CalendarToolbar: View {

    @Environment(\.calendar) private var calendar
    @Environment(\.locale) private var locale

    private static var monthFormatter: DateFormatter?

    @Binding private var isWeek: Bool
    private let todayButtonTitle: String
    private let selectedMonth: Date
    private let onTodayTapped: () -> Void
    private let onPreviousTapped: () -> Void
    private let onNextTapped: () -> Void

    init(isWeek: Binding<Bool>,
         todayButtonTitle: String,
         selectedMonth: Date,
         onPreviousTapped: @escaping () -> Void,
         onNextTapped: @escaping () -> Void,
         onTodayTapped: @escaping () -> Void) {
        self._isWeek = isWeek
        self.todayButtonTitle = todayButtonTitle
        self.selectedMonth = selectedMonth
        self.onPreviousTapped = onPreviousTapped
        self.onNextTapped = onNextTapped
        self.onTodayTapped = onTodayTapped
    }

    private var monthFormatter: DateFormatter {
        guard let formatter = CalendarToolbar.monthFormatter else {
            let formatter = DateFormatter(dateFormat: "MMMM yyyy", calendar: self.calendar, locale: self.locale)
            CalendarToolbar.monthFormatter = formatter
            return formatter
        }
        return formatter
    }

    var body: some View {
        HStack(spacing: 0) {
            Button(action: {
                self.isWeek.toggle()
            }, label: {
                HStack(spacing: 4) {
                    Text.title(self.monthFormatter.string(from: self.selectedMonth))
                    MaisonKitImage(source: .styledImage(identifier: "icon-up"))
                        .rotationEffect(self.isWeek ? .zero : .degrees(180))
                        .frame(width: 20, height: 20)
                }
            })
            .padding(.leading, 6)
            Spacer()
            Button(icon: .styledImage(identifier: "icon-left"), action: {
                self.onPreviousTapped()
            })
            Button(title: self.todayButtonTitle, action: {
                self.onTodayTapped()
            })
            Button(icon: .styledImage(identifier: "icon-right"), action: {
                self.onNextTapped()
            })
        }
        .style("background")
        .buttonStyle(.tertiary)
    }
}

#if DEBUG
struct CalendarToolbar_Previews: PreviewProvider {
    static var previews: some View {
        CalendarToolbar(isWeek: .constant(false),
                        todayButtonTitle: "Today",
                        selectedMonth: Date(),
                        onPreviousTapped: { },
                        onNextTapped: { },
                        onTodayTapped: { })
        .frame(width: 300, height: 100)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
