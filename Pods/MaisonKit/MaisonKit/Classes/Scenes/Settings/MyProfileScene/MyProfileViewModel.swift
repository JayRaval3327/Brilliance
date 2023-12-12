// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import MessageUI
import Combine

/// View model for the `MyProfileView`
/// Is responsible of the data displayed and the contact action handling
final class MyProfileViewModel: ObservableObject {

    private enum Labels {
        static let mailUnavailableTitle = MKLocalizedString("settings.toast.error.mail-unavailable.title",
                                                            comment: "The text to show on a toast message in Settings when mail is unavailable on your device")
        static let mailSentSuccessfully = MKLocalizedString("settings.toast.success.mail-sent.title",
                                                            comment: "The text to show when an email was sent successfuly to the CRM team")
        static let mailSendFailed = MKLocalizedString("settings.toast.error.mail-send-failed.title",
                                                      comment: "The text to show on a toast message in Settings when mail failed to send")
    }

    let fields: [GenericForm.Field<AnyFormData>]
    let data: CurrentValueSubject<AnyFormData, Never>
    let contactInformation: UserContact?
    private let router: MyProfileRouter

    init(router: MyProfileRouter) {
        self.router = router
        let displayFields = MaisonKitUser.currentLoggedInUser?.displayFields

        self.fields = displayFields?.map {
            if $0.isCopyable {
                return GenericForm.Field<AnyFormData>.copyValue(id: $0.id,
                                                                title: $0.title,
                                                                keyPath: \.[dynamicMember: $0.id])
            } else {
                return GenericForm.Field<AnyFormData>.text(id: $0.id,
                                                           title: $0.title,
                                                           keyPath: \.[dynamicMember: $0.id])
            }
        } ?? []

        self.data = CurrentValueSubject(AnyFormData(data: displayFields?.reduce([String: Any](), { acc, next in
            var acc = acc
            acc[next.id] = next.value.toString()
            return acc
        }) ?? [:]))

        self.contactInformation = MaisonKitUser.currentLoggedInUser?.contact
    }

    func didTapContact() {
        guard let email = MaisonKitUser.currentLoggedInUser?.email else { return }
        if Mail.canSendMail {
            let emailData = EmailData(emails: [email])
            self.router.presentMailComposer(emailData: emailData) { result in
                switch result {
                case .success:
                    ToastView.show(text: Labels.mailSentSuccessfully,
                                   style: .success)
                case .failure:
                    ToastView.show(text: Labels.mailSendFailed,
                                   style: .error)
                case .cancelled:
                    break
                }
            }
        } else {
            ToastView.show(text: Labels.mailUnavailableTitle,
                           style: .error)
        }
    }
}

extension MyProfileViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter {
        return self.router
    }
}
