// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A type that applies standard interaction behavior and a custom appearance to
/// all `Info`s within a view hierarchy.
///
/// To configure the current `Info` style for a view hierarchy, use the
/// `View/infoStyle(_:)` modifier.
public protocol InfoStyle {
    /// The configuration that has the views that are available for placing and styling within an `Info`.
    typealias Configuration = InfoStyleConfiguration
    /// The view that will be returned after configuring and placing all `Info` components.
    associatedtype Body: View

    /// Creates the body of the `Info` for each of the particular implementations of `InfoStyle`.
    /// Use the `configuration` parameter passed in to get access to the components in the `Info`.
    /// - Parameter configuration: the `InfoStyleConfiguration` to retrieve the properties of the info from
    /// - Returns: a new view, configured and styled.
    @ViewBuilder func makeBody(configuration: Self.Configuration) -> Self.Body
}
