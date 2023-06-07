// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension FormSchema {
    var formFieldsAsDynamicData: [String: Any] {
        return self.pages
            .reduce([String: Any]()) { partialResult, next -> [String: Any] in
                var partialResult = partialResult
                partialResult.merge(next.formFieldsAsDynamicData(),
                                    uniquingKeysWith: { $1 })
                return partialResult
            }
    }
}
