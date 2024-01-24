// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The configuration for a given `Info` view's style.
/// This configuration object holds the views that are available for any given `Infotyle` to work with.
public struct InfoStyleConfiguration {

    private enum Constants {
        static let iconSize = CGSize(width: 16, height: 16)
    }

    /// The label shown in the info
    public struct Label: View {
        private let text: String

        /// Creates a new `Label` view with the given text. This `String` is then
        /// inserted into a `Text` view and styled with `subtitle`.
        /// - Parameter text: The string to show as a label
        public init(text: String) {
            self.text = text
        }

        public var body: some View {
            Text.subtitle(self.text)
        }
    }

    /// The value shown in the info
    public struct Value: View {
        private let text: String

        /// Creates a new `Value` view with the given text. This `String` is then
        /// inserted into a `Text` view and styled with `title`.
        /// - Parameter text: The string to show as a value
        public init(text: String) {
            self.text = text
        }

        public var body: some View {
            Text.title(self.text)
        }
    }

    /// The icon shown in the info.
    public struct Icon: View {

        private let source: ImageSource

        /// Creates a new `Icon` for the info
        /// - Parameter source: The image source to use to represent the icon
        public init(source: ImageSource) {
            self.source = source
        }

        public var body: some View {
            return MaisonKitImage(source: self.source)
                .frame(width: Constants.iconSize.width,
                       height: Constants.iconSize.height)
        }
    }

    enum Mode {
        case label
        case icon
    }

    /// The label shown in the info.
    public private(set) var label: InfoStyleConfiguration.Label?

    /// The Value shown in the info.
    public private(set) var value: InfoStyleConfiguration.Value?

    /// The icon shown in the info.
    public private(set) var icon: InfoStyleConfiguration.Icon?

    let variant: InfoVariant?
    let alignment: HorizontalAlignment?
    let mode: Mode?

    var stylistIdentifier: StylistIdentifier {
        switch mode {
        case .icon, .none:
            return "info"
        case .label:
            return "info-label"
        }
    }

    var verticalAlignment: VerticalAlignment {
        switch mode {
        case .label, .none:
            return .firstTextBaseline
        case .icon:
            return .top
        }
    }
}
