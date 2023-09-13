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
        GenericForm.FormView(viewModel: self.viewModel)
            .withFloatingActionView(fabContent: {
                if self.viewModel.canDeleteClientList {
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
        Button(title: Labels.alertDeleteButtonTitle,
               expandHorizontally: true,
               action: self.viewModel.deleteClientListConfirmPopup)
        .buttonStyle(.alert)
        .padding(.horizontal)
        .padding(.vertical, 20)
    }
}
