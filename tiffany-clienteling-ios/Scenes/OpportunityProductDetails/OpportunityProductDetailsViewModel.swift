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
    let productID: String?
    let skuProduct: Product
    private let onDone: () -> Void
    @Published var quantity: Int
    @Published private(set) var totalPrice: Double = 0.0

    @Inject private var adapter: OpportunitiesAdapter
    
    @Published var isSaving = false
    private var cancellables = Set<AnyCancellable>()

    
    enum AddResult {
        case save(success: Bool)
    }
    
    private enum Labels {
        static let productAddFail = MKLocalizedString("opprtunity.product.fail", comment: "Text to show when the product failed to add in the opportunity")
    }
    
    init(router: OpportunityProductDetailsRouter,
         opportunityID: String,
         skuProduct: Product,
         quantity: Int,
         productID: String?,
         onDone: @escaping () -> Void) {
        self.router = router
        self.opportunityID = opportunityID
        self.quantity = quantity
        self.skuProduct = skuProduct
        self.onDone = onDone
        self.productID = productID
        calculateTotalPrice()
    }
    
    func calculateTotalPrice(){
        self.$quantity
            .map { [weak self] quantity in
                return Double(quantity) * (self?.skuProduct.price ?? 1)
            }
            .assign(to: \.totalPrice, on: self)
            .store(in: &self.cancellables)
    }
    
    @MainActor
    func addProductToOpprtunity() async {
        self.isSaving = true
        do {
            defer{
                self.isSaving = false
            }
            _ = try await self.adapter.upsertProductsToOpportunity(opportunityID: self.opportunityID,
                                                                products: [ProductAddDisplayable(id: productID, sku: self.skuProduct.sku, quantity: self.quantity)]).value
            self.onDone()
        } catch {
            self.isSaving = false
            print(error)
            ToastView.show(text: Labels.productAddFail, style: .error)
        }
    }
}
