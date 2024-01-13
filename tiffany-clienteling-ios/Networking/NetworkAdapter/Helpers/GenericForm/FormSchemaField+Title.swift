// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension FormSchemaField {
    var title: String {
        return self.translationKey.map { BLocalizedString($0, comment: "") } ?? ""
    }
}

extension PicklistOption {
    /// localized label
    var title: String {
        return BLocalizedString(self.label, comment: "")
    }
}
