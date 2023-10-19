//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

struct VirtualConsultationLinkView: View {

    @ObservedObject private var viewModel: VirtualConsultationLinkViewModel

    init(viewModel: VirtualConsultationLinkViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack {
            Text("VirtualConsultationLinkView")
            Text(self.viewModel.connectID)
        }
    }
}
