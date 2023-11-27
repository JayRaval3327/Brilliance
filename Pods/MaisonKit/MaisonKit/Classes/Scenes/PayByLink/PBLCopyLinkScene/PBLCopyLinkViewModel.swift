//  Copyright © 2021 LVMH. All rights reserved.

import Combine
import Biodag

final class PBLCopyLinkViewModel: GenericForm.ViewModel<AnyFormData> {

    private enum Labels {
        static let paymentURLCopiedText = MKLocalizedString("pay-by-link.copy.copy-success-toast.title",
                                                            comment: "The text to show in the toast message when a user copies the payment URL")
    }

    @Inject private var payByLinkAdapter: PayByLinkAdapter

    private var cancellables = Set<AnyCancellable>()
    private let onDone: () -> Void
    let orderId: String

    init(orderId: String, router: GenericFormRouter, onDone: @escaping () -> Void) {
        self.orderId = orderId
        self.onDone = onDone
        super.init(data: CurrentValueSubject(AnyFormData(data: [:])), isReadOnly: true, router: router)
    }

    func fetchOrderData() {
        self.payByLinkAdapter.getPaymentLink(orderID: self.orderId)
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.page = .loading(nil)
            })
            .flatMap { [payByLinkAdapter, orderId] linkResult -> AnyPublisher<Result<PBLCopyLinkFormDisplayable, ErrorDisplayable>, Error> in
                switch linkResult {
                case .success(let value):
                    return payByLinkAdapter.getCopyPaymentLinkDetails(linkID: value.id, orderID: orderId)
                case .failure(let error):
                    return Fail(error: error).eraseToAnyPublisher()
                }
            }
            .map(ResultState.fromResult)
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }.sink(receiveValue: { [weak self] result in
                switch result {
                case .waiting:
                    self?.page = .waiting
                case .loading(let displayable):
                    self?.page = .loading(displayable?.page)
                case .found(let displayable):
                    self?.page = .found(displayable.page)
                    self?.data.value = displayable.data
                case .failed(let error):
                    self?.page = .failed(error)
                }
            }).store(in: &self.cancellables)
    }

    func didTapDone() {
        self.onDone()
    }
}
