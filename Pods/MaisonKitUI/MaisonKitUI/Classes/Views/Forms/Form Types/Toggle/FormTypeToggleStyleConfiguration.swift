// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// The configuration for a given `FormTypeToggle` view's style.
/// This configuration object holds the views that are available for any given `FormTypeToggleStyle` to work with.
public struct FormTypeToggleStyleConfiguration {

    /// The title shown in the toggle
    public struct Title: View {
        private let text: String

        /// Creates a new `Title` view with the given text. This `String` is then
        /// inserted into a `Text` view and styled with `title`.
        /// - Parameter text: The string to show as a title
        public init(text: String) {
            self.text = text
        }

        public var body: some View {
            return Text(self.text)
                .style("title")
        }
    }

    /// The subtitle shown in the toggle
    public struct Subtitle: View {

        private let text: String

        /// Creates a new `Subtitle` view with the given text. This `String` is then
        /// inserted into a `Text` view and styled with `subtitle`.
        /// - Parameter text: The string to show as a subtitle
        public init(text: String) {
            self.text = text
        }

        public var body: some View {
            return Text(self.text)
                .style("subtitle")
        }
    }

    /// The badge shown in the toggle
    public struct BadgeView: View {

        private let text: String

        /// Creates a new `Badge` view with the given text.
        /// - Parameter text: The string to show as the badge
        public init(text: String) {
            self.text = text
        }

        public var body: some View {
            return Badge(value: self.text)
        }
    }

    /// The icon shown in the toggle.
    public struct Icon: View {

        private let source: ImageSource

        /// Creates a new `Icon` for the toggle
        /// - Parameter source: The image source to use to represent the icon
        public init(source: ImageSource) {
            self.source = source
        }

        public var body: some View {
            return MaisonKitImage(source: self.source)
                .frame(width: 30, height: 30)
        }
    }

    /// The trailing icon to be displayed on the view.
    public struct TrailingIcon: View {

        private let source: ImageSource

        /// Creates a new `TrailingIcon` for the toggle
        /// - Parameter source: The image source to use to represent the icon
        public init(source: ImageSource) {
            self.source = source
        }

        public var body: some View {
            return MaisonKitImage(source: self.source)
                .frame(width: 20, height: 20)
        }
    }

    /// The value to show in the view. This value will be true if the toggle is in "on" state or "false" if it is in "off" state.
    @Binding public private(set) var value: Bool
    /// The title shown in the toggle.
    public private(set) var title: FormTypeToggleStyleConfiguration.Title
    /// A description of the selected value from the toggle.
    public private(set) var subtitle: FormTypeToggleStyleConfiguration.Subtitle?
    /// A badge to display on the toggle component. Usually this badge is a small piece of text that grants the user additional context.
    public private(set) var badge: FormTypeToggleStyleConfiguration.BadgeView?
    /// The icon shown in the toggle.
    public private(set) var icon: FormTypeToggleStyleConfiguration.Icon?
    /// The trailing icon to be displayed on the view.
    public private(set) var trailingIcon: FormTypeToggleStyleConfiguration.TrailingIcon?

    /// Creates a new `FormTypeToggleStyleConfiguration`
    /// - Parameters:
    ///   - value: The value to show in the view. This value will be true if the toggle is in "on" state or "false" if it is in "off" state.
    ///   - title: The title shown in the toggle.
    ///   - subtitle: Optional.A description of the selected value from the toggle.
    ///   - badge: Optional. A badge to display on the toggle component. Usually this badge is a small piece of text that grants the user additional context.
    ///   - icon: Optional. The icon shown in the toggle.
    ///   - trailingIcon: Optional. The trailing icon to be displayed on the view.
    public init(value: Binding<Bool>,
                title: FormTypeToggleStyleConfiguration.Title,
                subtitle: FormTypeToggleStyleConfiguration.Subtitle? = nil,
                badge: FormTypeToggleStyleConfiguration.BadgeView? = nil,
                icon: FormTypeToggleStyleConfiguration.Icon? = nil,
                trailingIcon: FormTypeToggleStyleConfiguration.TrailingIcon? = nil) {
        self._value = value
        self.title = title
        self.subtitle = subtitle
        self.badge = badge
        self.icon = icon
        self.trailingIcon = trailingIcon
    }
}
