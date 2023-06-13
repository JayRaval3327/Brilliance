//
//  AddOpportunityView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import SwiftUI
import MaisonKit

struct AddOpportunityView: View {

    @ObservedObject private var viewModel: AddOpportunityViewModel

    init(viewModel: AddOpportunityViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
//        Text("Add OpportunitiesView")
        GenericForm.FormView(viewModel: viewModel)
    }
}
