// Copyright © 2020 LVMH. All rights reserved.

import Combine
import SwiftUI
import StylableSwiftUI

/// Client creation form view.
struct ClientListFormView: View {

    private enum Labels {
        static let alertDeleteButtonTitle = MKLocalizedString("list.edit.button.delete", comment: "Title of the delete list button")
    }

    @ObservedObject private var viewModel: ClientListFormViewModel

    /// Creates a new ClientListFormView
    /// - Parameter clientListFormViewModel: view model to handle creation of the client list
    init(clientListFormViewModel: ClientListFormViewModel) {
        self.viewModel = clientListFormViewModel
    }

    var body: some View {
        self.buildForm()
            .alert(alertContext: self.$viewModel.alertContext)
            .style("background")
            .edgesIgnoringSafeArea(.bottom)
            .resignKeyboardOnTapGesture()
    }

    @ViewBuilder
    private func buildForm() -> some View {
        VStack(spacing: 0) {
            GenericForm.FormView(viewModel: self.viewModel)
            Spacer()
            if self.viewModel.listId != nil {
                self.buildDeleteButton()
                    .keyboardAdaptive()
            }
        }
    }

    @ViewBuilder
    private func buildDeleteButton() -> some View {
        AlertButton(buttonData: ButtonData(label: Labels.alertDeleteButtonTitle,
                                           action: self.viewModel.deleteClientListConfirmPopup))
        .padding(.horizontal)
        .padding(.vertical, 20)
    }
}
