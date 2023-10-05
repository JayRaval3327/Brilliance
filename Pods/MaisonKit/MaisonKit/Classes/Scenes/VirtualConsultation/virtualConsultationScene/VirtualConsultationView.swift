//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

struct VirtualConsultationView: View {

    @ObservedObject private var viewModel: VirtualConsultationViewModel

    init(viewModel: VirtualConsultationViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Text("VirtualConsultationView")
            .alert(alertContext: self.$viewModel.alertContext)
    }
}
