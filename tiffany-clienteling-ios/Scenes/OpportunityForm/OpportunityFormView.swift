//
//  OpportunityFormView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import SwiftUI
import MaisonKit

struct OpportunityFormView: View {

    @ObservedObject private var viewModel: OpportunityFormViewModel

    init(viewModel: OpportunityFormViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericForm.FormView(viewModel: viewModel)
    }
}
