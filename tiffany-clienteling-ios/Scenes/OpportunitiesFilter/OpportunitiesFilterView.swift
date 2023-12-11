// 
//  OpportunitiesFilterView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

import SwiftUI
import MaisonKit
import MaisonKitUI

struct OpportunitiesFilterView: View {

    @ObservedObject private var viewModel: OpportunitiesFilterViewModel
    
    enum Labels {
        static let resultCount = MKLocalizedString("opportunities-filter.toolbar.matched-opportunities.title",
                                                   comment: "The text to show in the opportunity list with the number of opportunities matching the criteria")
    }

    init(viewModel: OpportunitiesFilterViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack {
            GenericForm.FormView(viewModel: viewModel)
            buidToolbar(resultCount: 1284)
        }.alert(alertContext: self.$viewModel.alertContext)
    }
    
    @ViewBuilder
    func buidToolbar(resultCount: Int?) -> some View {
        Toolbar(content: {
            HStack {
                Button(action: {
                    self.viewModel.didTapResetFilters()
                }, label: {
                    Text("Clear Filters")
                })
                
                Spacer()
                
                if let count = resultCount {
                    Text(String(format: Labels.resultCount, count))
                }
            }
            .padding(.horizontal)
        }, variant: .none)
    }
}
