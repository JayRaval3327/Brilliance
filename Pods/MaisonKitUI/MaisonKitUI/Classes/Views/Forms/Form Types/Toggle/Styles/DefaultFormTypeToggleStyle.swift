// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

public struct MKToggle<Label: View>: View {
    @EnvironmentObject private var container: UIKitStyleContainer
    private let toggle: () -> Toggle<Label>

    public init(isOn: Binding<Bool>, @ViewBuilder label: @escaping () -> Label) {
        self.toggle = {
            Toggle(isOn: isOn, label: label)
        }
    }

    public var body: some View {
        self.toggle()
            .tint(self.toggleTintColor)
    }

    private var toggleTintColor: Color? {
        return self.container.backgroundColor(for: "form-type-toggle/toggle").map { Color(uiColor: $0) }
    }
}

extension MKToggle where Label == Text {
    public init(_ titleKey: LocalizedStringKey, isOn: Binding<Bool>) {
        self.toggle = {
            Toggle(titleKey, isOn: isOn)
        }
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
                MKToggle("", isOn: configuration.$value)
                self.createTrailingIcon(configuration: configuration)
            }
        }
    }
}

public extension FormTypeToggleStyle where Self == DefaultFormTypeToggleStyle {

    /// Convenience var to create a new `FormTypeToggleStyle` of type `DefaultFormTypeToggleStyle`
    static var `default`: some FormTypeToggleStyle { return DefaultFormTypeToggleStyle() }
}
