// Copyright © 2021 LVMH. All rights reserved.

import Foundation

extension Result {
    var error: Error? {
        switch self {
        case .failure(let error):
            return error
        case .success:
            return nil
        }
    }

    var isSuccess: Bool {
        switch self {
        case .failure:
            return false
        case .success:
            return true
        }
    }
}
