// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension AnyFormData {

    subscript(dynamicMember member: String) -> ImageCarouselData? {
        get { self.data[member] as? ImageCarouselData }
        set { self.updateValue(newValue, forKey: member) }
    }

    subscript(dynamicMember member: String) -> [ImageCarouselData] {
        get { self.data[member] as? [ImageCarouselData] ?? [] }
        set { self.updateValue(newValue, forKey: member) }
    }
}
