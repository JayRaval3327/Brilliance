// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// Configuration for `WidgetHeadingStyle`
public struct WidgetHeadingConfiguration {

    /// Creates a new `WidgetHeadingConfiguration` used to create the views inside a `WidgetHeadingStyle`.
    /// - Parameters:
    ///   - title: The string to use to as the primary text that will appear on the heading widget
    ///   - subtitle: Optional. The string to use as a secondary text on the heading widget. Depending on the style it may be stacked below or next to the title.
    ///   - trailingView: Optional. A view used for extra context, usally used for a button, but it can be any view.
    public init<Trailing: View>(title: String,
                                subtitle: String? = nil,
                                trailingView: Trailing? = nil) {
        self.title = Title(title: title)
        self.subtitle = subtitle.map { Subtitle(subtitle: $0) }
        self.trailingView = trailingView.map { TrailingView(content: $0) }
    }

    /// The title of the heading
    public struct Title: View {
        let title: String

        public var body: some View {
            Text.title(self.title)
        }
    }

    /// The view will be displayed in trailing, holds the action normally.
    public struct TrailingView: View {
        let content: any View

        public var body: some View {
            self.content.eraseToAnyView()
                .padding(.trailing, 6)
        }
    }

    /// The subtitle view
    public struct Subtitle: View {
        let subtitle: String

        public var body: some View {
            Text.subtitle(self.subtitle)
                .lineLimit(1)
        }
    }

    /// The title of the heading
    public let title: Title

    /// The view will be displayed in trailing, holds the action normally.
    public let trailingView: TrailingView?

    /// The subtitle view
    public var subtitle: Subtitle?
}
