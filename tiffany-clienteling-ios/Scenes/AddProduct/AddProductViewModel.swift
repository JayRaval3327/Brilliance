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
    private let performAdd: Bool
    private let router: AddProductRouter
    private let onCancel: () -> Void
    private let onDone: (_ product: ProductOpportunityDisplayable?) -> Void
    
    @Inject private var adapter: OpportunitiesAdapter
    
    @Published var searchText = ""
    
    private var task: Task<Void, Never>?
    
    private enum Labels {
        static let productSearchFailText = MKLocalizedString("product.sku.search.fail", comment: "Text to show when the sku search fails")
    }
    
    init(opportunityId: String,
         performAdd: Bool,
         router: AddProductRouter,
         onCancel: @escaping () -> Void,
         onDone: @escaping (_ product: ProductOpportunityDisplayable?) -> Void) {
        self.opportunityId = opportunityId
        self.performAdd = performAdd
        self.router = router
        self.onCancel = onCancel
        self.onDone = onDone
    }
    
    func logViewAnalytics() {
        Analytics.log(AddProductOpportunityViewedEvent())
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
        self.router.presentProductDetailsScreen(productDisplayable: productDisplayable,
                                                opportunityID: opportunityId,
                                                performAdd: self.performAdd) { product in
            self.onDone(product)
        }
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    deinit {
        self.task?.cancel()
    }
}
