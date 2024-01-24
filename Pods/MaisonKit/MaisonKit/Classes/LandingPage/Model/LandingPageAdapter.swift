// Copyright © 2024 LVMH. All rights reserved.

import Combine

/// An adapter for the Landing page  of MaisonKit
public protocol LandingPageAdapter {

    /// A function that returns a publisher with a `LandingPageDisplayable` result
    /// - Parameters:
    ///   - id: The id of landing page
    ///   - actionPerformer: a closure that takes an action and performs it from the view model
    ///   - cancellableProvider: a closure that takes a `AnyCancellable` and stores it for the life cycle duration of the view
    /// - Returns: A publisher which, on success, will return a `LandingPageDisplayable` to be displayed in the `Landing page`.
    func getWidgets(for id: String?,
                    actionPerformer: @escaping (ActionType) -> Void,
                    cancellableProvider: @escaping (AnyCancellable) -> Void) -> AnyPublisher<Result<LandingPageDisplayable, ErrorDisplayable>, Error>

    /// Requests the actions to be displayed in the top-left corner of the `LandingPage`
    /// - Parameter id: The id of landing page
    /// - Returns: a publisher that, on success, will return a result containing either the array of actions for the navigation bar or an error.
    func getLeadingNavigationActions(for id: String?) -> AnyPublisher<[NavigationBarAction], Never>

    /// Requests the actions to be displayed in the top-trailing corner of the `LandingPage`
    /// - Parameter id: The id of landing page
    /// - Returns: a publisher that, on success, will return a result containing either the array of actions for the navigation bar  or an error.
    func getTrailingNavigationActions(for id: String?) -> AnyPublisher<[NavigationBarAction], Never>
}
