// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A `Heading` indicates a component with title and actions with different status
public struct WidgetHeading<T: View>: View {
    @Environment(\.widgetHeadingStyle) private var style

    private let title: String
    private var subtitle: String?
    private let trailingView: T?

    /// Creates a new `WidgetHeading` with a one view as trailingView.
    /// - Parameters:
    ///   - title: The title of the heading
    ///   - subtitle: The subtitle of the heading
    ///   - trailingView: The trailing view that will hold the action view, it can be a button as first condicate.
    public init(title: String,
                subtitle: String? = nil,
                @ViewBuilder trailingView: (() -> T)) {
        self.title = title
        self.subtitle = subtitle
        self.trailingView = trailingView()
    }

    public var body: some View {
        StylableGroup("heading-widget") {
            VStack(spacing: 0) {
                self.style.makeBody(configuration: WidgetHeadingConfiguration(title: self.title,
                                                                              subtitle: self.subtitle,
                                                                              trailingView: self.trailingView))
                .eraseToAnyView()
                .padding(.vertical, 10)
                .padding(.leading, 16)
                .padding(.trailing, 6)
                Divider()
            }
            .accessibilityLabel("widget_heading")
            .accessibilityValue("widget_heading_\(self.title)")
        }
    }
}

#if DEBUG
struct WidgetHeading_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            WidgetHeading(title: "First",
                          subtitle: "subtitle") {
                Button(title: "test", action: { print("button clicked") })
            }
            WidgetHeading(title: "Long title, Long title, Long title, Long title, Long title, Long title",
                          subtitle: "subtitle") {
                Button(title: "test", action: { print("button clicked") })
            }
            WidgetHeading(title: "First stacked",
                          subtitle: "subtitle") {
                Button(title: "test", action: { print("button clicked") })
            }
            .widgetHeadingStyle(.stacked)
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
