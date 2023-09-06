// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension AnyFormData {

    subscript(dynamicMember member: String) -> Data? {
        get { self.data[member] as? Data }
        set { self.updateValue(newValue, forKey: member) }
    }
}
