// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct WeekdayView: View {

    @Environment(\.calendar) private var calendar

    init() { }

    private var weekdaySymbols: [String] {
        let amountToMove = self.calendar.firstWeekday - 1 // firstWeekday is 1-based
        var symbols = self.calendar.shortWeekdaySymbols.dropFirst(amountToMove)
        let symbolsToMove = self.calendar.shortWeekdaySymbols[0..<amountToMove]
        symbols.append(contentsOf: symbolsToMove)
        return Array(symbols)
    }

    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(), count: self.weekdaySymbols.count)) {
            ForEach(0..<self.weekdaySymbols.count, id: \.self) { index in
                Text.subtitle(self.weekdaySymbols[index])
            }
        }
        .style("background")
    }
}

#if DEBUG
struct WeekdayView_Previews: PreviewProvider {
    static var previews: some View {
        WeekdayView()
            .inAllModes(stylist: .defaultStylist,
                        darkModeStylist: .darkModeStylist)
    }
}
#endif
