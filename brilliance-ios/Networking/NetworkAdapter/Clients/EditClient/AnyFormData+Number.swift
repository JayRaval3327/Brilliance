// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension AnyFormData {
    subscript(dynamicMember member: String) -> Double? {
        get { self.data[member] as? Double }
        set { self.updateValue(newValue, forKey: member) }
    }
}
