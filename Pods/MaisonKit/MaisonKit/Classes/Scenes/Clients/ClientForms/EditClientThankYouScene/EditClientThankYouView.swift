//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct EditClientThankYouView: View {

    @ObservedObject private var viewModel: EditClientThankYouViewModel

    init(viewModel: EditClientThankYouViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ResultStateViewBuilder(result: self.viewModel.thankYouData)
            .setLoadingView {
                InstructionsDisplayView(icon: .styledImage(identifier: "icon-lrg-welcome"),
                                        title: "Loading title",
                                        subtitle: "Loading subtitle that is a bit longer",
                                        instructionsDisplayable: InstructionsDisplayable(instructions: []))
        }.buildContent { data in
            InstructionsDisplayView(icon: .styledImage(identifier: "icon-lrg-welcome"),
                                    title: data.welcomeTitle,
                                    subtitle: data.welcomeSubtitle,
                                    instructionsDisplayable: InstructionsDisplayable(
                                        instructions: data.instructions),
                                    instructionsVariant: "appointment")
        }

        .padding(.horizontal)
        .padding(.bottom)
        .style("background")
    }
}
