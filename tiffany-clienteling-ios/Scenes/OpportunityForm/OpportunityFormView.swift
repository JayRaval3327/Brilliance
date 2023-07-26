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
    
    private enum Labels {
        static let alertDeleteButtonTitle = MKLocalizedString("opprtunity.edit.button.delete", comment: "Title of the delete list button")
    }

    var body: some View {
        VStack {
            GenericForm.FormView(viewModel: viewModel)
            self.buildDeleteButton()
        }
        .alert(alertContext: self.$viewModel.alertContext)
        .style("background")
        .edgesIgnoringSafeArea(.bottom)
        .resignKeyboardOnTapGesture()
    }
    
    @ViewBuilder
    private func buildDeleteButton() -> some View {
        if self.viewModel.isOpportunityEditable {
            AlertButton(buttonData: ButtonData(label: Labels.alertDeleteButtonTitle,
                                               action: self.viewModel.didTapDelete))
            .padding(.horizontal)
            .padding(.vertical, 20)
        }
    }
}
