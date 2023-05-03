// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import LocalAuthentication

private enum Labels {
    static let cancelAlertTitle = MKLocalizedString("clients.client-form.cancel-alert.title",
                                                    comment: "The cancel alert title when canceling edit/create client process")
    static let cancelAlertMessage = MKLocalizedString("clients.client-form.cancel-alert.message",
                                                      comment: "The cancel alert message when canceling edit/create client process")
    static let cancelAlertButtonTitle = MKLocalizedString("clients.client-form.cancel-alert.buttons.cancel.title",
                                                          comment: "The cancel button title when canceling edit/create client process")
    static let continueAlertButtonTitle = MKLocalizedString("clients.client-form.cancel-alert.buttons.continue.title",
                                                            comment: "The continue button title when canceling edit/create client process")
}

class SecureFormViewModel<T>: FormWizardViewModel<T> {

    private var authenticationContext = LAContext()

    func secureCancel(authenticateReason: String,
                      onSuccess: @escaping () -> Void) {
        if self.structure.isSuccess {
            self.alertContext = AlertContext(
                title: Labels.cancelAlertTitle,
                message: Labels.cancelAlertMessage,
                primaryButton: AlertContext.Button(title: Labels.continueAlertButtonTitle,
                                                   style: .cancel(action: { })),
                secondaryButton: AlertContext.Button(title: Labels.cancelAlertButtonTitle,
                                                     style: .destructive(action: { [weak self] in
                                                         self?.secureClose(reason: authenticateReason, onSuccess: onSuccess)
                                                     }))
            )
        } else {
            onSuccess()
        }
    }

    func secureSceneOnOpen(reason: String, onSuccess: @escaping () -> Void, onFail: @escaping () -> Void) {
        self.secureScene(reason: reason,
                         onDone: { didSucceed in
            didSucceed ? onSuccess() : onFail()
        })
    }

    func secureClose(reason: String, onSuccess: @escaping () -> Void) {
        self.authenticateDevice(reason: reason) { [weak self] isSuccess in
            guard let self else { return }
            if isSuccess {
                self.setupGuidedAccess(false)
                onSuccess()
            }
        }
    }

    private func setupGuidedAccess(_ enabled: Bool) {
        guard UIAccessibility.isGuidedAccessEnabled != enabled else { return }

        UIAccessibility.requestGuidedAccessSession(enabled: enabled) { success in
            print("Request guided access to \(enabled), success \(success)")
        }
    }

    private func authenticateDevice(reason: String, onDone: @escaping (_ isSuccess: Bool) -> Void) {
        self.authenticationContext = LAContext()
        self.authenticationContext.authenticateDevice(reason: reason,
                                                      onDone: onDone,
                                                      onPolicyFail: { [weak self] error in
            self?.alertContext = AlertContext(
                title: error.localizedTitle ?? "",
                message: error.localizedDescription,
                primaryButton: .cancel(action: {
                    onDone(false)
                })
            )
        })
    }

    private func secureScene(reason: String, onDone: @escaping (_ didSucceed: Bool) -> Void) {
        self.authenticateDevice(reason: reason) { [weak self] didSucceed in
            guard let self else { return }
            if didSucceed {
                self.setupGuidedAccess(true)
            }
            onDone(didSucceed)
        }
    }
}
