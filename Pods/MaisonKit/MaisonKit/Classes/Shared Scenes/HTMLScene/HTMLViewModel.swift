//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import MaisonKitUI
import WebKit

final class HTMLViewModel: ObservableObject {

    let pageTitle: String
    let html: String

    init(pageTitle: String,
         html: String) {
        self.pageTitle = pageTitle
        self.html = html
    }
}
