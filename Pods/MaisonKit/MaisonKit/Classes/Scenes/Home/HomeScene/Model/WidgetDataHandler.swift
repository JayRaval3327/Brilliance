// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine

/// A "mini" VM to pass data to the widget view
public struct WidgetDataHandler<DataType> {

    private let buildPublisher: () -> AnyPublisher<ResultState<DataType, ErrorDisplayable>, Never>
    private let storeCancellable: (AnyCancellable) -> Void

    /// Creats a Widget Data handler
    /// - Parameters:
    ///   - buildPublisher: a closure that retruns a publisher with the output of `Result<DataType, ErrorDisplayable>`
    ///   - storeCancellable: A closure that receives an AnyCancellable to store it.
    public init(buildPublisher: @escaping () -> AnyPublisher<ResultState<DataType, ErrorDisplayable>, Never>,
                storeCancellable: @escaping (AnyCancellable) -> Void) {
        self.buildPublisher = buildPublisher
        self.storeCancellable = storeCancellable
    }

    public func fetchData(completion: @escaping (ResultState<DataType, ErrorDisplayable>) -> Void) {
        self.storeCancellable(self.buildPublisher().sink(receiveValue: completion))
    }
}
