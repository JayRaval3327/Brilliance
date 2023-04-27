// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension MediaType {
    init?(imageStringURL: String?) {
        guard let imageSource = ImageSource(imageStringURL: imageStringURL) else { return nil }
        self = .image(source: imageSource)
    }
}
