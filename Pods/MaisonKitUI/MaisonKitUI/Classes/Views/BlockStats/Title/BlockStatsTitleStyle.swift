// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
/// A type that applies standard interaction behavior and a custom appearance to
/// all `BlockStatsTitle`s within a view hierarchy.
///
/// To configure the current `BlockStatsTitle` style for a view hierarchy, use the
/// `View/blockStatsTitleStyle(_:)` modifier.
public protocol BlockStatsTitleStyle {
    /// The configuration that has the views that are available for placing and styling within a `BlockStatsTitle`.
    typealias Configuration = BlockStatsTitleStyleConfiguration
    /// The view that will be returned after configuring and placing all `BlockStatsTitle` components.
    associatedtype Body: View

    /// Creates the body of the `BlockStatsTitle` for each of the particular implementations of `blockStatsTitleStyle`.
    /// Use the `configuration` parameter passed in to get access to the components in the `BlockStatsTitle`.
    /// - Parameter configuration: the `BlockStatsTitleStyleConfiguration` to retrieve the properties of the block title from
    /// - Returns: a new view, configured and styled.
    func makeBody(configuration: Self.Configuration) -> Self.Body
}
