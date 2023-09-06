// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

public extension FormTypePicklist where TrailingIcon == MaisonKitImage? {

    /// Creates a new `FormTypePicklist` with the given parameters
    /// - Parameters:
    ///   - selection: a binding of the selected option
    ///   - options: An array of options for selecting.
    ///   - titleForOption: a closure to get the title to display for each option passed in
    ///   - titleForSelection: a closure to get the title to display in the trailing edge of the field for the selected value.
    ///   - title: The title to display in the leading edge of the field.
    ///   - icon: Optional. An icon to display on the leading edge of the label. Defaults to `nil`.
    ///   - badge: Optional. A badge displayed next to the title. Defaults to `nil`.
    ///   - trailingIcon: Optional. An icon to display on the trailign edge of the form type. Defaults to `nil`.
    init(selection: Binding<Selection?>,
         options: [Selection],
         titleForOption: @escaping (Selection) -> String,
         titleForSelection: @escaping (Selection?) -> String?,
         title: String,
         icon: ImageSource? = nil,
         badge: String? = nil,
         trailingIcon: ImageSource? = nil) {
        self.init(selection: selection,
                  options: options,
                  titleForOption: titleForOption,
                  titleForSelection: titleForSelection,
                  title: title,
                  icon: icon,
                  badge: badge,
                  trailing: { trailingIcon.map { MaisonKitImage(source: $0) } })
    }

    /// Creates a new `FormTypePicklist` with the given parameters for multiple selection
    /// - Parameters:
    ///   - selection: a binding of the selected options
    ///   - options: An array of options for selecting.
    ///   - titleForOption: a closure to get the title to display for each option passed in
    ///   - titleForSelection: a closure to get the title to display in the trailing edge of the field for the selected value.
    ///   - title: The title to display in the leading edge of the field.
    ///   - icon: Optional. An icon to display on the leading edge of the label. Defaults to `nil`.
    ///   - badge: Optional. A badge displayed next to the title. Defaults to `nil`.
    ///   - trailingIcon: Optional. An icon to display on the trailign edge of the form type. Defaults to `nil`.
    init(selection: Binding<[Selection]>,
         options: [Selection],
         titleForOption: @escaping (Selection) -> String,
         titleForSelection: @escaping ([Selection]) -> String?,
         title: String,
         icon: ImageSource? = nil,
         badge: String? = nil,
         trailingIcon: ImageSource? = nil) {
        self.init(selection: selection,
                  options: options,
                  titleForOption: titleForOption,
                  titleForSelection: titleForSelection,
                  title: title,
                  icon: icon,
                  badge: badge,
                  trailing: { trailingIcon.map { MaisonKitImage(source: $0) } })
    }
}

public extension FormTypePicklist where TrailingIcon == Never? {

    /// Creates a new `FormTypePicklist` with the given parameters for multiple selection
    /// - Parameters:
    ///   - selection: a binding of the selected options
    ///   - options: An array of options for selecting.
    ///   - titleForOption: a closure to get the title to display for each option passed in
    ///   - titleForSelection: a closure to get the title to display in the trailing edge of the field for the selected value.
    ///   - title: The title to display in the leading edge of the field.
    ///   - icon: Optional. An icon to display on the leading edge of the label. Defaults to `nil`.
    ///   - badge: Optional. A badge displayed next to the title. Defaults to `nil`.
    init(selection: Binding<[Selection]>,
         options: [Selection],
         titleForOption: @escaping (Selection) -> String,
         titleForSelection: @escaping ([Selection]) -> String?,
         title: String,
         icon: ImageSource? = nil,
         badge: String? = nil) {
        self.init(selection: selection,
                  options: options,
                  titleForOption: titleForOption,
                  titleForSelection: titleForSelection,
                  title: title,
                  icon: icon,
                  badge: badge,
                  trailing: { return nil })
    }
}
