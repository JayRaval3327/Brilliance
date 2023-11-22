//
//  TestsUtils.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 22/11/2023.
//

import Foundation
import Combine
import MaisonKit

struct TestsUtils {
    static func createPublisher<T>(data: T) -> AnyPublisher<T, Error> {
        return Just(data).setFailureType(to: Error.self).eraseToAnyPublisher()
    }
    
    static func createPublisher<T>(resolved data: T) -> AnyPublisher<Result<T, ErrorDisplayable>, Error> {
        return Just(.success(data)).setFailureType(to: Error.self).eraseToAnyPublisher()
    }
    
    static func createFailedResultPublisher<T>(error: ErrorDisplayable) -> AnyPublisher<Result<T, ErrorDisplayable>, Error> {
        return Just(.failure(error)).setFailureType(to: Error.self).eraseToAnyPublisher()
    }
}
