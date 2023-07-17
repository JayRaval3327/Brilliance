// 
//  OpportunityProductDetailsViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-22.
//

import Combine
import MaisonKit
import Biodag

final class OpportunityProductDetailsViewModel: ObservableObject {

    private let router: OpportunityProductDetailsRouter
    private let opportunityID: String
    let skuProduct: Product
    private let onDone: () -> Void
    @Published var quantity: Int
    @Published var totalPrice: Double = 0.0

    @Inject private var adapter: OpportunitiesAdapter
    
    @Published var isSaving = false
    private var cancellables = Set<AnyCancellable>()

    
    enum AddResult {
        case save(success: Bool)
    }
    
    init(router: OpportunityProductDetailsRouter,
         opportunityID: String,
         skuProduct: Product,
         quantity: Int,
         onDone: @escaping () -> Void) {
        self.router = router
        self.opportunityID = opportunityID
        self.quantity = quantity
        self.skuProduct = skuProduct
        self.onDone = onDone
        
        calculateTotalPrice()
    }
    
    func calculateTotalPrice(){
        $quantity
                .map {[weak self] quantity in
                    return Double(quantity) * (self?.skuProduct.price ?? 1)
                }
                .assign(to: \.totalPrice, on: self)
                .store(in: &cancellables)
    }
    
    @MainActor
    func addProductToOpprtunity() async {
        let context = PutOpportunityProducts([UpdateProduct(quantity: Double(quantity), sku: skuProduct.sku)])
        self.isSaving = true
        do {
            defer{
                self.isSaving = false
            }
            _ = try await self.adapter.addSKUProduct(opportunityID: opportunityID,
                                                                    opportunityProducts: context).value
            self.onDone()
        } catch {
            self.isSaving = false
            print(error)
        }
    }
}
