// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The default block style. Displays a vertical stack of title and subtitle.
public struct DefaultBlockStyle: BlockStyle {

    /// Creates a new `DefaultBlockStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading) {
            configuration.title
            configuration.subtitle
        }
        // this was added previously on each Block element, and moved here since it's not relevant anymore for the .icon styleConfiguration.
        .padding(5)
    }
}

public extension BlockStyle where Self == DefaultBlockStyle {

    /// Convenience var to create a new `BlockStyle` of type `DefaultBlockStyle`
    static var `default`: some BlockStyle { return DefaultBlockStyle() }
}
