// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit
import StylableSwiftUI

extension Array where Element == ImageCarouselData {
    init(_ options: PicklistImageOptions) {
        self = options.options.map {
            switch $0.representation {
            case .imagePicklistValueHexCode(let hex):
                return ImageCarouselData(id: $0.value,
                                         content: .hex(hex.value),
                                         subtitle: $0.label,
                                         badge: nil)
            case .imagePicklistValueIcon(let icon):
                return ImageCarouselData(id: $0.value,
                                         content: .image(.styledImage(identifier: StylistIdentifier(icon.value))),
                                         subtitle: $0.label,
                                         badge: nil)
            case .imagePicklistValueImageURL(let imageURL):
                return ImageCarouselData(id: $0.value,
                                         content: .image(.url(imageURL.value)),
                                         subtitle: $0.label,
                                         badge: nil)
            }
        }
    }
}
