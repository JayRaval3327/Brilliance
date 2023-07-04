// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The default form type toggle style.
/// Shows a system toggle on the trailing edge of the view
public struct DefaultFormTypeToggleStyle: FormTypeToggleStyle {

    /// Creates a new `DefaultFormTypeToggleStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        self.createToggleGroup(stylistGroup: "form-type-toggle", isSelected: configuration.value) {
            HStack(spacing: 0) {
                self.createLeadingIcon(configuration: configuration)
                self.createTitleAndBadge(configuration: configuration)
                Spacer()
                self.createSubtitle(configuration: configuration)
                Toggle("", isOn: configuration.$value)
                    .style("toggle")
                self.createTrailingIcon(configuration: configuration)
            }
        }
    }
}

public extension FormTypeToggleStyle where Self == DefaultFormTypeToggleStyle {

    /// Convenience var to create a new `FormTypeToggleStyle` of type `DefaultFormTypeToggleStyle`
    static var `default`: some FormTypeToggleStyle { return DefaultFormTypeToggleStyle() }
}
