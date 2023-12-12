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
