// 
//  OpportunitiesFilterView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

import SwiftUI
import MaisonKit
import MaisonKitUI
import StylableSwiftUI

struct OpportunitiesFilterView: View {

    @ObservedObject private var viewModel: OpportunitiesFilterViewModel
    
    enum Labels {
        static let resultCount = MKLocalizedString("opportunities-filter.toolbar.matched-opportunities.title",
                                                   comment: "The text to show in the opportunity list with the number of opportunities matching the criteria")
        static let clearFilterTitle = MKLocalizedString("opportunities-filter.toolbar.clear-filters.title",
                                                        comment: "")
    }

    init(viewModel: OpportunitiesFilterViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack {
            GenericForm.FormView(viewModel: viewModel)
                .addStyledRowDivider()
            buidToolbar(resultCount: self.viewModel.resultCount)
        }.alert(alertContext: self.$viewModel.alertContext)
    }
    
    @ViewBuilder
    func buidToolbar(resultCount: Int) -> some View {
        Toolbar(content: {
            HStack {
                StylableGroup("button-icon-left") {
                    Button(action: {
                        self.viewModel.didTapResetFilters()
                    }, label: {
                        Text(verbatim: Labels.clearFilterTitle)
                            .style("title")
                    })
                }
                
                Spacer()
                StylableGroup("button-icon-right") {
                    if resultCount != 0 {
                        Text(String(format: Labels.resultCount, resultCount))
                            .style("title")
                    }
                }
            }
            .padding(.horizontal)
        }, variant: .none)
    }
}
