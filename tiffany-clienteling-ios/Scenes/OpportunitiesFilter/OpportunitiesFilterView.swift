// 
//  OpportunitiesFilterView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

import SwiftUI
import MaisonKit

struct OpportunitiesFilterView: View {

    @ObservedObject private var viewModel: OpportunitiesFilterViewModel

    init(viewModel: OpportunitiesFilterViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericForm.FormView(viewModel: viewModel)
    }
}
