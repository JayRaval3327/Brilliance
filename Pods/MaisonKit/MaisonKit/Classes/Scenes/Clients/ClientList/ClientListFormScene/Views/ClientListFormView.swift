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
    @State private var isKeyboardVisible = false

    /// Creates a new ClientListFormView
    /// - Parameter clientListFormViewModel: view model to handle creation of the client list
    init(clientListFormViewModel: ClientListFormViewModel) {
        self.viewModel = clientListFormViewModel
    }

    private var notificationPublisher: AnyPublisher<NotificationCenter.Publisher.Output, Never> {
        return NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)
            .merge(with: NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification))
                .eraseToAnyPublisher()
    }

    var body: some View {
        GenericForm.FormView(viewModel: self.viewModel)
            .withFloatingActionView(fabContent: {
                if self.viewModel.canDeleteClientList {
                    self.buildDeleteButton()
                }
            })
            .alert(alertContext: self.$viewModel.alertContext)
            .resignKeyboardOnTapGesture()
            .onReceive(self.notificationPublisher, perform: { notification in
                self.isKeyboardVisible = notification.name == UIResponder.keyboardWillShowNotification
            })
    }

    @ViewBuilder
    private func buildDeleteButton() -> some View {
        Button(title: Labels.alertDeleteButtonTitle,
               expandHorizontally: true,
               action: self.viewModel.deleteClientListConfirmPopup)
        .buttonStyle(.alert)
        .padding(.horizontal)
        .padding(.top)
        .padding(.bottom, self.isKeyboardVisible ? nil : 0)
    }
}
