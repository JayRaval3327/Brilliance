// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

extension ImageSource {
    init?(imageStringURL: String?) {
        if let imageStringURL, let imageUrl = URL(string: imageStringURL) {
            self = .url(imageUrl)
        } else {
            return nil
        }
    }
}
