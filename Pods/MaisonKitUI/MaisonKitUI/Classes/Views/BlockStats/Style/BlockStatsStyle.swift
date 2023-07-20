// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
/// A type that applies standard interaction behavior and a custom appearance to
/// all `BlockStats`s within a view hierarchy.
///
/// To configure the current `BlockStatsStyle` style for a view hierarchy, use the
/// `View/blockStatsStyle(_:)` modifier.
public protocol BlockStatsStyle {
    /// The configuration that has the views that are available for placing and styling within a `BlockStats`
    typealias Configuration = BlockStatsStyleConfiguration
    /// The view that will be returned after configuring and placing all `BlockStats` components.
    associatedtype Body: View
    /// Creates the body of the `BlockStats` for each of the particular implementations of `blockStatsStyle`.
    /// Use the `configuration` parameter passed in to get access to the components in the `BlockStats`.
    /// - Parameter configuration: the `BlockStatsStyleConfiguration` to retrieve the properties of the block title from
    /// - Returns: a new view, configured and styled.
    func makeBody(configuration: Self.Configuration) -> Self.Body
}
