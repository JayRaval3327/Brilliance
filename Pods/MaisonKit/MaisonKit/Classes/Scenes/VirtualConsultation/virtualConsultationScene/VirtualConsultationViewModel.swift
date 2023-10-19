//  Copyright © 2023 LVMH. All rights reserved.

import Combine
import Biodag
import BambuserLiveShoppingOnetoOne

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

    @Published var alertContext: AlertContext?
    @Inject private var adapter: VirtualConsultationAdapter
    @Published private(set) var configuration: ResultState<VirtualConsultationConfiguration, ErrorDisplayable> = .waiting
    let virtualConsultationEvent = PassthroughSubject<BambuserLiveShoppingOnetoOne.AgentEvent, Never>()

    private var cancellables: Set<AnyCancellable> = []
    let connectID: String

    init(router: VirtualConsultationRouter,
         connectID: String) {
        self.connectID = connectID
        self.router = router
    }

    func presentLeavingConfirmation(onConfirm: @escaping () -> Void) {
        let primaryButton = AlertContext.Button(
            title: Labels.cancelAlertButtonTitle,
            style: .default(action: {})
        )
        let secondaryButton = AlertContext.Button(
            title: Labels.leaveSessionAlertButtonTitle,
            style: .destructive(action: {
                onConfirm()
            })
        )
        self.alertContext = AlertContext(
            title: Labels.alertTitle,
            message: Labels.alertMeassage,
            primaryButton: primaryButton,
            secondaryButton: secondaryButton
        )
    }

    func startVirtualConsultation() {
        self.adapter.getConfiguration()
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.configuration = .loading(nil)
            })
            .map(ResultState.fromResult)
            .sink { [weak self] completion in
                switch completion {
                case .failure(let error):
                    self?.configuration = .failed(ErrorDisplayable(error))
                case .finished:
                    break
                }
            } receiveValue: { [weak self] result in
                self?.configuration = result
            }.store(in: &self.cancellables)
    }

    func getToken(onDone: @escaping (String?) -> Void) {
        self.adapter.getCurrentIDToken()
            .sink(receiveCompletion: { completion in
                switch completion {
                case .finished:
                    break
                case .failure:
                    onDone(nil)
                }
            }, receiveValue: { idToken in
                onDone(idToken)
            })
            .store(in: &self.cancellables)
    }

    func handleVCEvents(_ event: BambuserLiveShoppingOnetoOne.AgentEvent) {
        self.virtualConsultationEvent.send(event)
    }
}
