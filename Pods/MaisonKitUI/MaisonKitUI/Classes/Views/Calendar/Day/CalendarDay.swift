// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct CalendarDay: View {

    private let day: String
    private let numberOfIndicators: UInt
    private let variant: CalendarDayVariant?

    private enum Constants {
        static let maximumNumberOfIndicators: UInt = 3
    }

    init(day: String, numberOfIndicators: UInt = 0, variant: CalendarDayVariant? = nil) {
        self.day = day
        self.numberOfIndicators = min(Constants.maximumNumberOfIndicators, numberOfIndicators)
        self.variant = variant
    }

    var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "calendar-day", variant: self.variant)) {
            VStack(spacing: 3) {
                Text.title(self.day)
                    .frame(width: 34, height: 34)
                    .style("background")
                self.indicatorView
            }
        }
    }

    @ViewBuilder
    private var indicatorView: some View {
        if self.numberOfIndicators > 0 {
            HStack(spacing: 2) {
                ForEach(0..<Int(self.numberOfIndicators), id: \.self) { _ in
                    Indicator(size: 5)
                }
            }
        }
    }
}

#if DEBUG
struct CalendarDay_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            HStack(alignment: .top) {
                CalendarDay(day: "00")
                CalendarDay(day: "00", numberOfIndicators: 2)
                CalendarDay(day: "00", numberOfIndicators: 6)
                CalendarDay(day: "00", numberOfIndicators: 1)
            }
            HStack(alignment: .top) {
                CalendarDay(day: "00", variant: .selected)
                CalendarDay(day: "00", numberOfIndicators: 2, variant: .selected)
                CalendarDay(day: "00", numberOfIndicators: 6, variant: .selected)
                CalendarDay(day: "00", numberOfIndicators: 1, variant: .selected)
            }
            HStack(alignment: .top) {
                CalendarDay(day: "00", variant: .disabled)
                CalendarDay(day: "00", numberOfIndicators: 2, variant: .disabled)
                CalendarDay(day: "00", numberOfIndicators: 6, variant: .disabled)
                CalendarDay(day: "00", numberOfIndicators: 1, variant: .disabled)
            }
            HStack(alignment: .top) {
                CalendarDay(day: "00", variant: .highlighted)
                CalendarDay(day: "00", numberOfIndicators: 2, variant: .highlighted)
                CalendarDay(day: "00", numberOfIndicators: 6, variant: .highlighted)
                CalendarDay(day: "00", numberOfIndicators: 1, variant: .highlighted)
            }
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
