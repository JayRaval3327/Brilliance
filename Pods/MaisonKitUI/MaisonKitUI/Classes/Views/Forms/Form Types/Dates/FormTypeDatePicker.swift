// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A picker component to use to get dates and times.
public struct FormTypeDatePicker: View {

    @Binding private var date: Date?
    private let isExpanded: Bool
    private let pickerComponents: DatePickerComponents
    private let timeZone: TimeZone
    private let titleForValue: (Date?) -> String

    /// Creates a new `FormTypeDatePicker`
    /// - Parameters:
    ///   - date: the binding to use for the date selected form this picker
    ///   - timeZone: the timezone for the date picker
    ///   - pickerComponents: the components to display on the date picker. Use this to confgure the picker as date or time picker.
    ///   - isExpanded: whether the component starts as expanded or not.
    ///   - titleForValue: A closure to return a title for a given date. Usually, you would use a `DateFormatter` to get the string to display.
    public init(date: Binding<Date?>,
                timeZone: TimeZone,
                pickerComponents: DatePickerComponents,
                isExpanded: Bool = false,
                titleForValue: @escaping (Date?) -> String) {
        self._date = date
        self.isExpanded = isExpanded
        self.timeZone = timeZone
        self.titleForValue = titleForValue
        self.pickerComponents = pickerComponents
    }

    public var body: some View {
        FormTypeBaseDatePicker(object: self.$date,
                               isExpanded: self.isExpanded,
                               titleForValue: self.titleForValue,
                               expandedView: {
            DatePicker("", selection: self.$date.getRequired(), displayedComponents: self.pickerComponents)
                .environment(\.timeZone, self.timeZone)
                .datePickerStyle(.wheel)
                .labelsHidden()
        })
    }
}

extension Binding where Value == Date? {
    func getRequired() -> Binding<Date> {
        return Binding<Date> { () -> Date in
            return self.wrappedValue ?? Date()
        } set: { (newValue: Date) in
            self.wrappedValue = newValue
        }
    }
}
