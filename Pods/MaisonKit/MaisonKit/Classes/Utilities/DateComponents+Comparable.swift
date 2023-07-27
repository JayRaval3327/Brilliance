// Copyright © 2023 LVMH. All rights reserved.

import Foundation

extension DateComponents: Comparable {
    public static func < (lhs: DateComponents, rhs: DateComponents) -> Bool {
        let now = Date()
        let calendar = Calendar.current
        guard let lhsDate = calendar.date(byAdding: lhs, to: now),
                let rhsDate = calendar.date(byAdding: rhs, to: now) else { return false }
        return lhsDate < rhsDate
    }
}
