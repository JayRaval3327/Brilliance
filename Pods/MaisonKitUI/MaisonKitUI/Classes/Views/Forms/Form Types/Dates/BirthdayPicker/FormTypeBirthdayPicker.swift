// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A picker component to use to get dates with an optional year.
public struct FormTypeBirthdayPicker: View {

    @Binding private var birthday: Birthday?
    private let isExpanded: Bool
    private let titleForValue: (Birthday?) -> String

    /// Creates a new `FormTypeBirthdayPicker`
    /// - Parameters:
    ///   - birthday: the object to store the selected date to.
    ///   - isExpanded: whether or not the picker starts out in expanded mode.
    ///   - titleForValue: a closure to return a string from a date that has been selected
    public init(birthday: Binding<Birthday?>,
                isExpanded: Bool = false,
                titleForValue: @escaping (Birthday?) -> String) {
        self._birthday = birthday
        self.isExpanded = isExpanded
        self.titleForValue = titleForValue
    }

    public var body: some View {
        FormTypeBaseDatePicker(object: self.$birthday,
                               isExpanded: self.isExpanded,
                               titleForValue: self.titleForValue,
                               expandedView: {
            BirthdayPicker(selection: self.$birthday.getRequired())
        })
    }
}

private extension Binding where Value == Birthday? {
    func getRequired() -> Binding<Birthday> {
        return Binding<Birthday> { () -> Birthday in
            return self.wrappedValue ?? Birthday()
        } set: { (newValue: Birthday) in
            self.wrappedValue = newValue
        }
    }
}
