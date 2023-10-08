//  Copyright © 2023 LVMH. All rights reserved.

import Combine

final class VirtualConsultationViewModel: ObservableObject {
    enum Labels {
        static let alertTitle = MKLocalizedString("virtual-consultation.leave-alert.title",
                                                  comment: "The title of the confirmation alert to leave a session of a virtual consultation")
        static let alertMeassage = MKLocalizedString("virtual-consultation.leave-alert.message",
                                                     comment: "The message of the confirmation button to leave a session of a virtual consultation")
        static let cancelAlertButtonTitle = MKLocalizedString("virtual-consultation.leave-alert.button.cancel.title",
                                                              comment: "The title of the cancel button in alert to allow user to continue the virtual consulatation")
        static let leaveSessionAlertButtonTitle = MKLocalizedString("virtual-consultation.leave-alert.button.leave.title",
                                                                    comment: "The title of the confirmation button to leave a session of a virtual consultation")
    }

    private let router: VirtualConsultationRouter
    private let onLeave: () -> Void
    private let onFinish: () -> Void
    @Published var alertContext: AlertContext?

    init(router: VirtualConsultationRouter,
         onLeave: @escaping (() -> Void),
         onFinish: @escaping (() -> Void)) {
        self.router = router
        self.onLeave = onLeave
        self.onFinish = onFinish
    }

    func presentLeavingConfirmation() {
        let primaryButton = AlertContext.Button(
            title: Labels.cancelAlertButtonTitle,
            style: .default(action: {})
        )
        let secondaryButton = AlertContext.Button(
            title: Labels.leaveSessionAlertButtonTitle,
            style: .destructive(action: { [weak self] in
                self?.onLeave()
            })
        )
        self.alertContext = AlertContext(
            title: Labels.alertTitle,
            message: Labels.alertMeassage,
            primaryButton: primaryButton,
            secondaryButton: secondaryButton
        )
    }

    func finishVirtualconsultation() {
        self.onFinish()
    }

}
