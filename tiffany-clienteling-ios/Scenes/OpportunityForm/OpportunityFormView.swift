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
        GenericForm.FormView(viewModel: viewModel)
            .withFloatingActionView(fabContent: {
            if self.viewModel.isOpportunityEditable {
                self.buildDeleteButton()
                    .keyboardAdaptive()
            }
        })
        .alert(alertContext: self.$viewModel.alertContext)
        .style("background")
        .edgesIgnoringSafeArea(.bottom)
        .resignKeyboardOnTapGesture()
    }
    
    @ViewBuilder
    private func buildDeleteButton() -> some View {
        AlertButton(buttonData: ButtonData(label: Labels.alertDeleteButtonTitle,
                                           action: self.viewModel.didTapDelete))
        .padding(.horizontal)
        .padding(.vertical, 20)
    }
}
