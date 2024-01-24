// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine

final class Client360DetailsViewModel: GenericForm.ViewModel<AnyFormData> {

    private enum Labels {
        static let defaultNavigationBarTitle = MKLocalizedString("client360.details.navigationBar.title",
                                                                 comment: "Title for the client 360 details subview navigation bar")
        static let successEditProfileToastMessage = MKLocalizedString("client360.details.edit-profile.success-toast-message",
                                                                      comment: "The success toast message to show in client details screen ufter editing the client profile.")
    }

    /// The string to use as a title for the screen
    let title: String
    private let clientId: String
    private let router: Client360DetailsRouter
    private var cancellables = Set<AnyCancellable>()

    @Inject private var client360Adapter: Client360Adapter

    init(title: String?, clientId: String, router: Client360DetailsRouter) {
        self.clientId = clientId
        self.title = title ?? Labels.defaultNavigationBarTitle
        self.router = router
        super.init(data: CurrentValueSubject(AnyFormData(data: [:])),
                   isReadOnly: true,
                   router: router)
    }

    func fetchClientData() {
        self.fetchClientDetails()
    }

    func fetchClientDetails() {
        self.page = .loading(nil)
        self.client360Adapter.getClientDetails(clientId: self.clientId)
            .catch { Just(.failure(ErrorDisplayable($0))) }
            .sink(receiveValue: { [weak self] result in
                guard let self else { return }
                switch result {
                case .success(let displayable):
                    self.page = .found(displayable.page)
                    self.data.send(displayable.data)
                case .failure(let error):
                    self.page = .failed(error)
                }
            })
            .store(in: &self.cancellables)
    }

    func didTapEditClientButton() {
        self.router.presentEditClient(clientID: self.clientId, onSuccess: {
            ToastView.show(text: Labels.successEditProfileToastMessage, style: .success)
        })
    }

    func logViewAnalytics() {
        Analytics.log(PersonalInformationViewedEvent())
    }
}
