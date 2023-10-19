//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct HTMLView: View {

    @ObservedObject private var viewModel: HTMLViewModel

    init(viewModel: HTMLViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        WebView(htmlSource: .string(self.viewModel.html))
    }
}
