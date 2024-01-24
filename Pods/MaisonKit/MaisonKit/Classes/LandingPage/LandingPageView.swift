//  Copyright © 2024 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A structure representing a landing page view.
public struct LandingPageView: View {

    @ObservedObject private var viewModel: LandingPageViewModel

    /// Initializes a new instance of LandingPageView
    /// - Parameter viewModel: The view model for the landing page.
    public init(viewModel: LandingPageViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        ResultStateViewBuilder(result: self.viewModel.result)
            .setErroredAction(ButtonData(label: GeneralErrorLabel.retryButtonTitle,
                                         icon: "icon-retry",
                                         action: self.viewModel.fetchItems))
            .setLoadingView {
                StylableAnimatedView("loading")
            }
            .buildContent(self.buildMainView)
    }

    @ViewBuilder
    private func buildMainView(displayable: LandingPageDisplayable) -> some View {
        StylableGroup("widget-list") {
            MKList {
                ForEach(displayable.widgets) { widget in
                    widget.builder.buildWidget()
                        .eraseToAnyView()
                }
                .environment(\.isLoading, self.viewModel.isRefreshing)
            }.refreshable {
                self.viewModel.fetchItems()
            }
        }
    }
}
