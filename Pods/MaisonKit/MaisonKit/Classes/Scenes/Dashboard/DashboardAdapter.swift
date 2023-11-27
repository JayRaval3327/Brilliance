// Copyright © 2020 LVMH. All rights reserved.

import Combine

/// An adapter to retrieve dashboard details
public protocol DashboardAdapter {

    /// Retrieves the items in the dashboard for the current logged in user.
    /// - Parameters:
    ///   - filters: a dictionary of filters to apply to the dashboard result
    /// - Returns: A publisher that, when resolved, will return a `Result` of either `DashboardDisplayable` or an `ErrorDisplayable`.
    func getDashboardItems(filters: SelectedFilters?) -> AnyPublisher<Result<DashboardDisplayable, ErrorDisplayable>, Error>
}
