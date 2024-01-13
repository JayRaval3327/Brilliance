// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension FormSchemaField {
    var translatedPlaceholder: String {
        return self.placeholder.map { BLocalizedString($0, comment: "") } ?? ""
    }
}
