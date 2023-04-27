// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A type that applies standard interaction behavior and a custom appearance to
/// all `FormTypeToggle`s within a view hierarchy.
///
/// To configure the current `FormTypeToggle` style for a view hierarchy, use the
/// `View/formTypeToggleStyle(_:)` modifier.
public protocol FormTypeToggleStyle {
    /// The configuration that has the views that are available for placing and styling within a `FormTypeToggle`.
    typealias Configuration = FormTypeToggleStyleConfiguration
    /// The view that will be returned after configuring and placing all `FormTypeToggle` components.
    associatedtype Body: View

    /// Creates the body of the `FormTypeToggle` for each of the particular implementations of `FormTypeToggleStyle`.
    /// Use the `configuration` parameter passed in to get access to the components in the `FormTypeToggle`.
    /// - Parameter configuration: the `FormTypeToggleStyleConfiguration` to retrieve the properties of the toggle from
    /// - Returns: a new view, configured and styled.
    func makeBody(configuration: Self.Configuration) -> Self.Body
}
