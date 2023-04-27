// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An object to represent birthday with an optional year. Can be use in generic form `birthday` field.
public struct Birthday: Equatable {
    /// The birthday day in month
    public var day: Int
    /// The birthday month
    public var month: Int
    /// Optional. The birthday day in year
    public var year: Int?

    /// Creates a new `Birthday`
    /// - Parameters:
    ///   - day: The birthday day in month
    ///   - month: The birthday month
    ///   - year: Optional. The birthday day in year
    public init(day: Int, month: Int, year: Int? = nil) {
        self.day = day
        self.month = month
        self.year = year
    }

    /// Creates a new `Birthday` by setting the day and month to the current day and month
    public init() {
        self.day = Calendar.gregorian.component(.day, from: Date())
        self.month = Calendar.gregorian.component(.month, from: Date())
    }

    /// Whether this daye is valid or not.
    /// If the year is not set, we give it a default year of 2020 for the sake of validation because 2020 was a leap year and so feb 29th will be a valid date.
    public var isValid: Bool {
        var components = self.dateComponents
        if self.year == nil {
            components.year = 2020
        }
        return components.isValidDate
    }

    func getEarliestClosestValidValue() -> Birthday {
        var validValue = self
        while !validValue.isValid {
            validValue = Birthday(day: validValue.day - 1, month: validValue.month, year: validValue.year)
        }
        return validValue
    }
}

public extension Birthday {

    /// Retrieves the date components for this birthday.
    var dateComponents: DateComponents {
        return DateComponents(calendar: .gregorian, year: self.year, month: self.month, day: self.day)
    }
}
