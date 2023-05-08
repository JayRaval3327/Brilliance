// MH Private Clienteling
// 18/08/2022

import Foundation
import Combine
import MaisonKit

extension Publisher where Failure == Error {
    
    /// Acts just like replaceError but with a closure that gets passed the error as a parameter.
    /// useful you want to turn a publisher to be a publisher that never fails, but you want to know the error beforehand.
    /// - Parameter handler: error handler that returns publishers Output.
    /// - Returns: The publisher without errors.
    func mapErrorToResult(_ handler: @escaping (Error) -> Output) -> AnyPublisher<Output, Never> {
        self.catch { Just(handler($0)) }.eraseToAnyPublisher()
    }
}
