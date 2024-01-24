// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A type that applies standard interaction behavior and a custom appearance to
/// all `WidgetHeading`s within a view hierarchy.
///
/// To configure the current `WidgetHeading` style for a view hierarchy, use the
/// `View/WidgetHeadingStyle(_:)` modifier.
public protocol WidgetHeadingStyle {
    /// The configuration that has the views that are available for placing and styling within a `WidgetHeading`.
    typealias Configuration = WidgetHeadingConfiguration
    /// The view that will be returned after configuring and placing all `FormTypeSelect` components.
    associatedtype Body: View

    /// Creates the body of the `FormTypeSelect` for each of the particular implementations of `FormTypeSelectStyle`.
    /// Use the `configuration` parameter passed in to get access to the components in the `FormTypeSelect`.
    /// - Parameter configuration: the `FormTypeSelectStyleConfiguration` to retrieve the properties of the `FormTypeSelect`
    /// - Returns: a new view, configured and styled.
    func makeBody(configuration: Self.Configuration) -> Self.Body
}
