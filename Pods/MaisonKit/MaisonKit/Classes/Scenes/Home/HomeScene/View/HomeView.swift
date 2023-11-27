//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct HomeView: View {

    @ObservedObject private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        ResultStateViewBuilder(result: self.viewModel.result)
            .setErroredAction(ButtonData(label: GeneralErrorLabel.retryButtonTitle,
                                         icon: "icon-retry",
                                         action: self.viewModel.fetchHomeItems))
            .setLoadingView {
                StylableAnimatedView("loading")
            }
            .buildContent(self.buildMainView)
    }

    @ViewBuilder
    private func buildMainView(home: HomeDisplayable) -> some View {
        StylableGroup("widget-list") {
            MKList {
                ForEach(home.widgets) { widget in
                    widget.builder.buildWidget()
                        .eraseToAnyView()
                }
                .environment(\.isLoading, self.viewModel.isRefreshing)
            }.refreshable {
                self.viewModel.fetchHomeItems()
            }
        }
    }
}
