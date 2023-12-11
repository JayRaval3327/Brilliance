//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

struct EditAppointmentView: View {

    @ObservedObject private var viewModel: EditAppointmentViewModel

    init(viewModel: EditAppointmentViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericForm.FormView(viewModel: self.viewModel)
            .accessibilityIdentifier("details_container")
            .alert(alertContext: self.$viewModel.alertContext)
            .withFloatingActionView(fabContent: self.buildBottomButton)
    }

    @ViewBuilder
    private func buildBottomButton() -> some View {
        if self.viewModel.displayable.isSuccess && self.viewModel.isCancellable {
            self.buildCancelButton()
        }
    }

    @ViewBuilder
    private func buildCancelButton() -> some View {
        AppointmentCancelButton(isCancelling: self.viewModel.isCancelling,
                                didTap: self.viewModel.didTapCancelButton)
    }
}
