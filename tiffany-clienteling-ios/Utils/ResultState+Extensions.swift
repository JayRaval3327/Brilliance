//
//  ResultState+Extensions.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import Foundation
import MaisonKit

extension ResultState {

    var isWaiting: Bool {
        switch self {
        case .waiting:
            return true
        default:
            return false
        }
    }

    static func fromResult(result: Result<T, E>) -> ResultState<T, E> {
        switch result {
        case .failure(let error):
            return .failed(error)
        case .success(let value):
            return .found(value)
        }
    }
}
extension ResultState {
    func map<Out>(_ map: (T) -> Out) -> ResultState<Out, ErrorDisplayable> where E == ErrorDisplayable {
        switch self {
        case .found(let item):
            return .found(map(item))
        case .failed(let error):
            return .failed(error)
        case .loading(let item):
            if let item {
                return .loading(map(item))
            } else {
                return .loading(nil)
            }
        case .waiting:
            return .waiting
        }
    }
}
