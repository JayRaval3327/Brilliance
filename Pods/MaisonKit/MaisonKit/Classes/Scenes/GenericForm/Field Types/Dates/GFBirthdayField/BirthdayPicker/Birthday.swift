// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

/// An object to represent birthday with an optional year. Can be use in generic form `birthday` field.
public extension Birthday {

    /// Parse this `Birthday` object to string
    /// - Returns: a formatted string for this `Birthday` object
    func toString() -> String {
        // The leap year defines so we can retrieve format/validation for February 29th.
        // The value could be any leap year and should not be in use after getting the component.
        guard self.isValid, let date = self.getDateComponents(defaultYear: 2020).date else {
            return MKLocalizedString("generic-form.field.birthday.invalid-selection.title",
                                     comment: "The title to show instead of the value when the selected value is invalid for birthday field in generic form")
        }
        let formatter: DateFormatter = self.year != nil ? DateFormatter.default : DateFormatter.monthAndDateFormatter
        return formatter.string(from: date)
    }
}

private extension Birthday {
    func getDateComponents(defaultYear: Int) -> DateComponents {
        var components = self.dateComponents
        components.year = self.year ?? defaultYear
        return components
    }
}

private extension DateFormatter {
    static let monthAndDateFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = .autoupdatingCurrent
        dateFormatter.setLocalizedDateFormatFromTemplate("d, MMMM")
        return dateFormatter
    }()
}
