// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension FormSchemaField {
    var title: String {
        return self.translationKey.map { MKLocalizedString($0, comment: "") } ?? ""
    }
}

extension PicklistOption {
    var localizedLabel: String {
        return MKLocalizedString(self.label, comment: "")
    }
}
