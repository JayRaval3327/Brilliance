//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

struct EditClientConfirmationView: View {

    private enum Labels {
        static let confirmButtonTitle = MKLocalizedString("clients.edit-client.confirmation.confirm-button.title",
                                                          comment: "The title of the button to confirm changes to a client's record")
        // swiftlint:disable line_length
        static let confirmButtonSubtitle = MKLocalizedString("clients.edit-client.confirmation.confirm-button.subtitle",
                                                             comment: "The subtitle of the button to confirm changes to a client's record. This explains the action tapping on the button will have.")
        // swiftlint:enable line_length
    }

    @ObservedObject private var viewModel: EditClientConfirmationViewModel

    init(viewModel: EditClientConfirmationViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericFormView(viewModel: self.viewModel)
            .withFloatingActionView {
                VStack(spacing: 20) {
                    Button(title: Labels.confirmButtonTitle,
                           isLoading: self.viewModel.isSaving,
                           expandHorizontally: true,
                           action: self.viewModel.didTapApplyButton)
                    .buttonStyle(.primary)
                    Text(Labels.confirmButtonSubtitle)
                        .style("body")
                        .padding(.horizontal)
                }.padding(.horizontal)
            }
    }
}
