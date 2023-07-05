// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public extension Text {

    /// Creates a new `Text` view with the given string and styles it with a `title` identrifier
    /// - Parameter text: The string to use to initialize the `Text` view
    /// - Returns: A view wrapped in the `title` style
    @ViewBuilder static func title(_ text: String) -> some View {
        Text(text).style("title")
    }

    /// Creates a new `Text` view with the given string and styles it with a `subtitle` identrifier
    /// - Parameter text: The string to use to initialize the `Text` view
    /// - Returns: A view wrapped in the `subtitle` style
    @ViewBuilder static func subtitle(_ text: String) -> some View {
        Text(text).style("subtitle")
    }

    /// Creates a new `Text` view with the given string and styles it with a `body` identrifier
    /// - Parameter text: The string to use to initialize the `Text` view
    /// - Returns: A view wrapped in the `body` style
    @ViewBuilder static func body(_ text: String) -> some View {
        Text(text).style("body")
    }
}
