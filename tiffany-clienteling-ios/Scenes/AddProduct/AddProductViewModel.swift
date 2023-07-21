// 
//  AddProductViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//

import Combine
import Biodag
import MaisonKit

@MainActor
final class AddProductViewModel: ObservableObject {
    
    private var opportunityId: String
    private let router: AddProductRouter
    private let onCancel: () -> Void
    private let onDone: (EditResult) -> Void
    
    @Inject private var adapter: OpportunitiesAdapter
    
    @Published var searchText = ""
    
    private var task: Task<Void, Never>?
    
    enum EditResult {
        case save(success: Bool)
    }
    
    private enum Labels {
        static let productSearchFailText = MKLocalizedString("product.sku.search.fail", comment: "Text to show when the sku search fails")
    }
    
    init(opportunityId: String,
         router: AddProductRouter,
         onCancel: @escaping () -> Void,
         onDone: @escaping (_ result: EditResult) -> Void = { _ in }) {
        self.opportunityId = opportunityId
        self.router = router
        self.onCancel = onCancel
        self.onDone = onDone
    }
    
    func didTapScanProduct() {
        self.router.presentScanBarcode { [weak self] reference in
            self?.fetchProduct(sku: reference)
        }
    }
    
    func getProduct(sku: String) {
        self.fetchProduct(sku: sku)
    }
    
    private func fetchProduct(sku: String) {
        self.task?.cancel()
        self.task = Task {
            let publisher = self.adapter.searchProduct(sku: sku, opportunityID: opportunityId).mapErrorToResult { .failure(ErrorDisplayable($0)) }
            let result = try? await publisher.getAsync()
            if Task.isCancelled { return }
            self.handleResponse(productDisplayable: result?.value)
        }
    }
    
    @MainActor
    func handleResponse(productDisplayable: ProductOpportunityDisplayable?) {
        guard let productDisplayable else {
            ToastView.show(text: Labels.productSearchFailText, style: .error)
            return
        }
        self.router.presentProductDetailsScreen(productDisplayable: productDisplayable, opportunityID: opportunityId) { _ in
            self.onDone(.save(success: true))
        }
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    func didTapSave() {
        self.onDone(.save(success: true))
    }
    
    deinit {
        self.task?.cancel()
    }
}
