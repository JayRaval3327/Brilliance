//  Copyright © 2023 LVMH. All rights reserved.

import Combine

final class VirtualConsultationLinkViewModel: ObservableObject {
    let connectID: String

    init(connectID: String) {
        self.connectID = connectID
    }
}
