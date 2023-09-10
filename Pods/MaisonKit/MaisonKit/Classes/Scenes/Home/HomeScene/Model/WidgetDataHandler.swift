// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine

/// A "mini" VM to pass data to the widget view
public struct WidgetDataHandler<DataType> {

    private let publisher: AnyPublisher<ResultState<DataType, ErrorDisplayable>, Never>
    private let storeCancellable: (AnyCancellable) -> Void

    /// Creats a Widget Data handler
    /// - Parameters:
    ///   - publisher: a publisher with the output of `Result<DataType, ErrorDisplayable>`
    ///   - storeCancellable: A closure that receives an AnyCancellable to store it.
    public init(publisher: (any Publisher<ResultState<DataType, ErrorDisplayable>, Never>),
                storeCancellable: @escaping (AnyCancellable) -> Void) {
        self.publisher = publisher.eraseToAnyPublisher()
        self.storeCancellable = storeCancellable
    }

    public func fetchData(completion: @escaping (ResultState<DataType, ErrorDisplayable>) -> Void) {
        completion(.loading(nil))
        self.storeCancellable(self.publisher.sink(receiveValue: completion))
    }
}
