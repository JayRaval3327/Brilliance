// 
//  OpportunitySearchView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import SwiftUI

struct OpportunitySearchView: View {

    @ObservedObject private var viewModel: OpportunitySearchViewModel

    init(viewModel: OpportunitySearchViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Text("OpportunitySearchView")
    }
}