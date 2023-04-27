// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A checkbox toggle style.
/// Shows a custom toggle as a checkbox on the leading edge of the view
public struct CheckboxFormTypeToggleStyle: FormTypeToggleStyle {

    /// Creates a new `DefaultFormTypeToggleStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        self.createToggleGroup(stylistGroup: "form-type-toggle-check", isSelected: configuration.value) {
            HStack(spacing: 0) {
                self.createCheckbox()
                self.createLeadingIcon(configuration: configuration)
                self.createTitleAndBadge(configuration: configuration)
                Spacer()
                self.createSubtitle(configuration: configuration)
                self.createTrailingIcon(configuration: configuration)
            }
        }
    }
}

public extension FormTypeToggleStyle where Self == CheckboxFormTypeToggleStyle {

    /// Convenience var to create a new `FormTypeToggleStyle` of type `CheckboxFormTypeToggleStyle`
    static var checkbox: some FormTypeToggleStyle { return CheckboxFormTypeToggleStyle() }
}
