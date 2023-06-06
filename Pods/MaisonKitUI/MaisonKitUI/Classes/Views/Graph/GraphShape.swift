// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A type that applies standard interaction behavior and a custom appearance to
/// all `Graph`s within a view hierarchy.
///
/// To configure the current `Graph` style for a view hierarchy, use the
/// `View/GraphShape(_:)` modifier.
public protocol GraphShape {
    /// The configuration that has the views that are available for placing and styling within a `Graph`.
    typealias Configuration = GraphShapeConfiguration
    /// The view that will be returned after configuring and placing all `Graph` components.
    associatedtype Body: View

    /// Creates the body of the `Graph` for each of the particular implementations of `GraphShape`.
    /// Use the `configuration` parameter passed in to get access to the components in the `Graph`.
    /// - Parameter configuration: the `GraphShapeConfiguration` to retrieve the properties of the graph from
    /// - Returns: a new view, configured and styled.
    func makeBody(configuration: Self.Configuration) -> Self.Body
}
