//  Copyright © 2023 LVMH. All rights reserved.

import Combine

final class VirtualConsultationLinkViewModel: ObservableObject {
    let linkID: String

    init(linkID: String) {
        self.linkID = linkID
    }
}
