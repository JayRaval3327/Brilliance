// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension FormSchemaField {
    var title: String {
        return self.translationKey.map { LocalizedString($0, comment: "") } ?? ""
    }
}

extension PicklistOption {
    /// localized label
    var title: String {
        return LocalizedString(self.label, comment: "")
    }
}
