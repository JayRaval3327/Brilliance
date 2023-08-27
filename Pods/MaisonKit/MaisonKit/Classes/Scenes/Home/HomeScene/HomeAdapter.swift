// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine

/// An adapter for the home page feature of MaisonKit
public protocol HomeAdapter {

    /// A function that returns a publisher with a `HomeDisplayable` result
    /// - Parameters:
    ///   - actionPerformer: a closure that takes an action and performs it from the view model
    ///   - cancellableProvider: a closure that takes a `AnyCancellable` and stores it for the life cycle duration of the view
    /// - Returns: A publisher which, on success, will return a `HomeDisplayable` to be displayed in the home screen.
    func getWidgets(actionPerformer: @escaping (ActionType) -> Void,
                    cancellableProvider: @escaping (AnyCancellable) -> Void) -> AnyPublisher<Result<HomeDisplayable, ErrorDisplayable>, Error>

    /// Requests the actions to be displayed in the top-left corner of the home view
    /// - Returns: a publisher that, on success, will return a result containing either the array of actions for the navigation bar in the client's screen or an error.
    func getLeadingNavigationActions() -> AnyPublisher<[NavigationBarAction], Never>

    /// Requests the actions to be displayed in the top-trailing corner of the home view
    /// - Returns: a publisher that, on success, will return a result containing either the array of actions for the navigation bar in the client's screen or an error.
    func getTrailingNavigationActions() -> AnyPublisher<[NavigationBarAction], Never>
}
