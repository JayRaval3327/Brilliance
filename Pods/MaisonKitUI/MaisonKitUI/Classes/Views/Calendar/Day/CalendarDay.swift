// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct CalendarDay: View {

    private let day: String
    private let variant: CalendarDayVariant?

    init(day: String, variant: CalendarDayVariant? = nil) {
        self.day = day
        self.variant = variant
    }

    var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "calendar-day", variant: self.variant)) {
            VStack {
                Text.title(self.day)
            }
            .frame(width: 50, height: 50)
            .style("background")
        }
    }
}

#if DEBUG
struct CalendarDay_Previews: PreviewProvider {
    static var previews: some View {
        CalendarDay(day: "00")
            .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
