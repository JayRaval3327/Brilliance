//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine
import BambuserLiveShoppingOnetoOne

final class VirtualConsultationViewController: StylableViewController<VirtualConsultationView> {
    private enum Labels {
        static let navigationBarTitle = MKLocalizedString("virtual-consultation.title",
                                                          comment: "Title for the virtual consulation screen")
        static let navigationBarLeaveButtonTitle = MKLocalizedString("virtual-consultation.navigationBar.leading.leave-button.title",
                                                                     comment: "Title for the navigation bar button that leave the consultation")
    }
    var onLeave: (() -> Void)?
    var viewModel: VirtualConsultationViewModel! {
        didSet {
            self.childView = VirtualConsultationView(viewModel: self.viewModel)
        }
    }

    private static var consultationController: UIViewController?

    private var cancellables = Set<AnyCancellable>()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.isModalInPresentation = true
        self.title = Labels.navigationBarTitle
        self.viewModel.startVirtualConsultation()
        self.viewModel.virtualConsultationEvent.sink { [weak self] event in
            switch event {
            case .refreshSsoToken(responseId: let responseId):
                self?.viewModel.getToken(onDone: { idToken in
                    if let idToken {
                        LiveShoppingAgentContext.shared.agentView?.refreshSsoToken(ssoToken: idToken, responseId: responseId)
                    } else {
                        // No way to return an error, so set this to an empty string
                        LiveShoppingAgentContext.shared.agentView?.refreshSsoToken(ssoToken: "", responseId: responseId)
                    }
                })
            case .willMinimize:
                Self.consultationController = self?.navigationController
                self?.dismiss(animated: true)
            case .callStatusUpdate(let status):
                switch status {
                case .disconnected:
                    Self.consultationController = nil
                    self?.onLeave?()
                default:
                    break
                }
            default: break
            }
        }.store(in: &self.cancellables)
        if let onLeave {
            self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.navigationBarLeaveButtonTitle),
                                                       accessibilityIdentifier: "leave_button",
                                                       action: { [weak self] in
                self?.viewModel.presentLeavingConfirmation {
                    Self.consultationController = nil
                    onLeave()
                }
            }))
        }

        MinimizedState.shared.registerRestoreAction { _ in
            guard let consultationController = Self.consultationController else { return }
            let controllerToPresent = consultationController.navigationController ?? consultationController
            UIApplication.shared.sceneKeyWindow?.rootViewController?.present(controllerToPresent, animated: true)
        }
    }

    deinit {
        MinimizedState.shared.remove()
    }
}
