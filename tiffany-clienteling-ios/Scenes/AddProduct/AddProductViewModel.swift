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
    
    private var opportunityId : String
    private let router: AddProductRouter
    private let onCancel: () -> Void
    private let onDone: (EditResult) -> Void
    
    @Inject private var adapter: OpportunitiesAdapter
    
    @Published var searchText = ""
        
    enum EditResult {
        case save(success: Bool)
    }
    
    private enum Labels {
        static let productSearchFailText = MKLocalizedString("product.sku.search.fail", comment: "Text to show when the sku search fails")
    }
    
    init(opportunityId : String,
         router: AddProductRouter,
         onCancel: @escaping () -> Void,
         onDone: @escaping (_ result: EditResult) -> Void = { _ in }) {
        self.opportunityId = opportunityId
        self.router = router
        self.onCancel = onCancel
        self.onDone = onDone
    }
    
    func didTapScanProduct() {
        self.router.presentScanBarcode { [router] reference in
            //            router.presentProductDetails(context: .product(productId: reference, masterId: nil))
        }
    }
    
    func getProduct() async {
        let stream = self.adapter.searchProduct(sku: self.searchText)
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
        for await result in stream {
            self.handleResponse(productDisplayable: result.value)
        }
    }
    
    func handleResponse(productDisplayable: OpportunityProductDisplayable?){
        if let productDisplayable{
            self.router.presentProductDetailsScreen(productDisplayable: productDisplayable, opportunityID: opportunityId) { _ in
                self.onDone(.save(success: true))
            }
        }
        else{
            ToastView.show(text: Labels.productSearchFailText, style: .error)
        }
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    func didTapSave(){
        self.onDone(.save(success: true))
    }
}
