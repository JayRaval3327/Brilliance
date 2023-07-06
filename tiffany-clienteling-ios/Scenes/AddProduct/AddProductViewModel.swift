// 
//  AddProductViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//

import Combine
import Biodag
import MaisonKit

final class AddProductViewModel: ObservableObject {
    
    private var opportunityId : String
    private let router: AddProductRouter
    private let onCancel: () -> Void
    private let onDone: (EditResult) -> Void
    
    private var searchSubscription: AnyCancellable?
    
    @Inject private var adapter: OpportunitiesAdapter
    
    @Published var searchText = ""
        
    enum EditResult {
        case save(success: Bool)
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
    
    func getProduct(){
        self.adapter.searchProduct(sku: self.searchText)
    }
    
    func didTapNext(){
        self.router.presentProductDetailsScreen(productSKU: "")
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    func didTapSave(){
        self.onDone(.save(success: true))
    }
    
    func stopListeningToSearchTextUpdates() {
        if !self.searchText.isEmpty {
            self.searchText = ""
        }
        self.searchSubscription?.cancel()
        self.searchSubscription = nil
    }

    func startListeningToSearchTextUpdates() {
        self.searchSubscription = self.$searchText
            .dropFirst()
            .removeDuplicates()
            .sink(receiveCompletion: { $0 },
                  receiveValue: { value in
                print(value)
            })
    }
}
