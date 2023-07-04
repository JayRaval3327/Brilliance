// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension FormSchema {
    var formFieldsAsDynamicData: [String: Any] {
        return self.pages
            .reduce(into: [String: Any]()) { partialResult, next in
                partialResult.merge(next.formFieldsAsDynamicData(),
                                    uniquingKeysWith: { $1 })
            }
    }
}

