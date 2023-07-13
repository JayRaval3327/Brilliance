// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

public struct MKToggle: View {
    @EnvironmentObject private var container: UIKitStyleContainer
    @Binding private var isOn: Bool

    public init(isOn: Binding<Bool>) {
        self._isOn = isOn
    }

    public var body: some View {
        Toggle("", isOn: $isOn)
            .tint(self.toggleTintColor)
    }

    private var toggleTintColor: Color? {
        return self.container.backgroundColor(for: "form-type-toggle/toggle").map { Color(uiColor: $0) }
    }
}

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
                MKToggle(isOn: configuration.$value)
                self.createTrailingIcon(configuration: configuration)
            }
        }
    }
}

public extension FormTypeToggleStyle where Self == DefaultFormTypeToggleStyle {

    /// Convenience var to create a new `FormTypeToggleStyle` of type `DefaultFormTypeToggleStyle`
    static var `default`: some FormTypeToggleStyle { return DefaultFormTypeToggleStyle() }
}
