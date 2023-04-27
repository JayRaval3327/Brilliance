// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A stacked toggle style.
/// Shows a system toggle on the trailing edge of the view with the title and subtitle stacked vertically
public struct StackedFormTypeToggleStyle: FormTypeToggleStyle {

    /// Creates a new `DefaultFormTypeToggleStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        self.createToggleGroup(stylistGroup: "form-type-toggle-stacked", isSelected: configuration.value) {
            HStack(spacing: 0) {
                self.createLeadingIcon(configuration: configuration)
                VStack(alignment: .leading, spacing: 0) {
                    self.createTitleAndBadge(configuration: configuration)
                    self.createSubtitle(configuration: configuration)
                }
                Spacer()
                Toggle("", isOn: configuration.$value)
                self.createTrailingIcon(configuration: configuration)
            }
        }
    }
}

public extension FormTypeToggleStyle where Self == StackedFormTypeToggleStyle {

    /// Convenience var to create a new `FormTypeToggleStyle` of type `StackedFormTypeToggleStyle`
    static var stacked: some FormTypeToggleStyle { return StackedFormTypeToggleStyle() }
}
