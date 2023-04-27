// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A form type that shows a toggle to represent a boolean value
public struct FormTypeToggle: View {

    @Environment(\.toggleStyle) private var style

    @Binding private var value: Bool
    private let icon: ImageSource?
    private let title: String
    private let badge: String?
    private let subtitle: String?
    private let trailingIcon: ImageSource?

    /// Creates a new `FormTypeToggle`
    /// - Parameters:
    ///   - value: The binding to the value the toggle controls
    ///   - icon: Optional. An icon to display on the leading edge of the view.
    ///   - title: The title to display on the view. Usually appears on the leading edge.
    ///   - badge: Optional. A badge to display on the trailing edge of the title.
    ///   - subtitle: Optional. A description to show on the contol. Usually adds extra context.
    ///   - trailingIcon: An icon to display on the trailing edge of the view.
    public init(value: Binding<Bool>,
                icon: ImageSource?,
                title: String,
                badge: String?,
                subtitle: String?,
                trailingIcon: ImageSource?) {
        self._value = value
        self.icon = icon
        self.title = title
        self.badge = badge
        self.subtitle = subtitle
        self.trailingIcon = trailingIcon
    }

    public var body: some View {
        self.style
            .makeBody(configuration: FormTypeToggleStyleConfiguration(value: self.$value,
                                                                      title: FormTypeToggleStyleConfiguration.Title(text: self.title),
                                                                      subtitle: self.subtitle.map { FormTypeToggleStyleConfiguration.Subtitle(text: $0) },
                                                                      badge: self.badge.map { FormTypeToggleStyleConfiguration.BadgeView(text: $0) },
                                                                      icon: self.icon.map { FormTypeToggleStyleConfiguration.Icon(source: $0) },
                                                                      trailingIcon: self.trailingIcon.map { FormTypeToggleStyleConfiguration.TrailingIcon(source: $0) })
        )
        .eraseToAnyView()
        .contentShape(Rectangle())
        .onTapGesture {
            self.value.toggle()
        }
    }
}

#if DEBUG
struct FormTypeToggle_Previews: PreviewProvider {

    private struct WrapperView: View {
        @State private var value: Bool = false

        var body: some View {
            FormTypeToggle(value: self.$value,
                           icon: .system(name: "star"),
                           title: "Value",
                           badge: "(1)",
                           subtitle: "Description",
                           trailingIcon: .system(name: "checkmark"))
        }
    }

    static var previews: some View {
        VStack {
            WrapperView()
            WrapperView().formTypeToggleStyle(.stacked)
            WrapperView().formTypeToggleStyle(.checkbox)
            WrapperView().formTypeToggleStyle(.checkboxStacked)
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
