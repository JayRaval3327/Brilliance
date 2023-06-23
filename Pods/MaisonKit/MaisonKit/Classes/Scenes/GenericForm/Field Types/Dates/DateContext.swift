// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A convenience type to hold an instance of a `Date` and whether or not the resulting field
/// should concern itself only with the date or the date and time.
/// Use this to model date keypaths where you want to be able to decide which formatter to use
/// to send the data back to the server
public struct DateContext: Equatable {
    /// The date to observe and change
    public let date: Date
    /// Use this value to give yourself some extra context when you receive this value back from MaisonKit
    public let isDateOnly: Bool

    /// Create a new instance of `DateContext`
    /// - Parameters:
    ///   - date: The date to observe and change
    ///   - isDateOnly: Use this value to give yourself some extra context when you receive this value back from MaisonKit
    public init(date: Date, isDateOnly: Bool) {
        self.date = date
        self.isDateOnly = isDateOnly
    }
}

public extension AnyFormData {
    subscript(dynamicMember member: String) -> DateContext? {
        get { self.data[member] as? DateContext }
        set { self.updateValue(newValue, forKey: member) }
    }
}
