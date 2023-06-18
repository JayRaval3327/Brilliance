// Copyright © 2023 LVMH. All rights reserved.

import Foundation
public struct CalendarDayVariant: Variant {

    /// A selected state usually used when the day is in selection mode e.g. when a date has been selected from the calendar
    public static let selected: CalendarDayVariant = "selected"
    /// A disabled state for use when the day cannot be interacted with
    public static let disabled: CalendarDayVariant = "disabled"
    /// A highlighted state used to indicate that the day is in highlighted state.
    public static let highlighted: CalendarDayVariant = "highlighted"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
