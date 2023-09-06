// Copyright © 2023 LVMH. All rights reserved.

import Foundation

extension Calendar {
    func startOfMonth(for date: Date) -> Date {
        self.date(
            from: self.dateComponents([.year, .month], from: date)
        ) ?? date
    }

    func midnightDate(date: Date) -> Date {
        let components = self.dateComponents([.year, .month, .day], from: date)
        return self.date(from: components) ?? date
    }

    func endOfMonth(for date: Date) -> Date {
        return self.date(byAdding: DateComponents(month: 1, day: -1), to: self.startOfMonth(for: date)) ?? date
    }
}
