//  Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct PBLCopyLinkView: View {

    @ObservedObject private var viewModel: PBLCopyLinkViewModel

    init(viewModel: PBLCopyLinkViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericForm.FormView(viewModel: self.viewModel)
    }
}
