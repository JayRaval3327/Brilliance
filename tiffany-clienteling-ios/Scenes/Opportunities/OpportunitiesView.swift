// 
//  OpportunitiesView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI

struct OpportunitiesView: View {

    @ObservedObject private var viewModel: OpportunitiesViewModel

    init(viewModel: OpportunitiesViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
//        TertiaryButton(buttonData: ButtonData(label: "Add New",
//                                              icon: "icon-add",
//                                              action: {
//        }))
        MKList {
            buildOpportunityList()
        }
    }
    
    @ViewBuilder
    private func buildOpportunityList() -> some View {
        ForEach(0..<3) { index in
            self.buildOpportunityItems()
        }
        .padding()
    }
    
    @ViewBuilder
    private func buildOpportunityItems() -> some View {
        Button(action: {
            print("TAP!!!")
        },
               label: {
            OpportunityItemView(title: "Title", subTitle: "SubTitle")
                .contentShape(Rectangle())
                .styleAsListRow(includeDivider: true)
        }).frame(height: 55)
    }
    
}
