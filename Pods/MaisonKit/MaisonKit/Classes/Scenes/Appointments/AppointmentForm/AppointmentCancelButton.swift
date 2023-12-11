// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

struct AppointmentCancelButton: View {

    private enum Labels {
        static let buttonTitle = MKLocalizedString("appointment-details.appointment-cancelled.button.label",
                                                   comment: "The title of a red button in the detail of an appointment that cancel the appointment when tapped")
    }

    private enum AccessibilityIdentifiers {
        static let cancelButton = "cancel_appointment"
    }

    let isCancelling: Bool
    let didTap: () -> Void

    var body: some View {
        Button(title: Labels.buttonTitle,
               isLoading: self.isCancelling,
               expandHorizontally: true,
               action: self.didTap)
        .buttonStyle(.alert)
        .accessibilityIdentifier(AccessibilityIdentifiers.cancelButton)
        .padding()
    }
}
