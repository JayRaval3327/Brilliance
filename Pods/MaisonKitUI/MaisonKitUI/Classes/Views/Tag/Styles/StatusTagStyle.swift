// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The status tag style.
public struct StatusTagStyle: TagStyle {

    private let indicatorColor: Color?

    /// Creates a new `StatusTagStyle`.
    /// - Parameter indicatorColor: Optional. The indicator indicator color.
    public init(indicatorColor: Color? = nil) {
        self.indicatorColor = indicatorColor
    }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "tag-status", variant: configuration.variant)) {
            Label(title: {
                configuration.title
            }, icon: {
                Indicator(contentType: self.indicatorColor.map { .color($0) }, size: 9)
            }).labelStyle(TagStatusLabelStyle())
                .padding(.horizontal, 4)
                .padding(.vertical, configuration.padded ? 5 : 2)
                .style("background")
        }
    }
}

private struct TagStatusLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 4) {
            configuration.icon
            configuration.title
        }
    }
}

public extension TagStyle where Self == StatusTagStyle {

    /// Convenience function to create a new `TagStyle` of type `StatusTagStyle`
    /// - Parameter indicatorColor: Optional. The indicator indicator color.
    /// - Returns: `StatusTagStyle`
    static func status(indicatorColor: Color? = nil) -> StatusTagStyle {
        return StatusTagStyle(indicatorColor: indicatorColor)
    }
}
