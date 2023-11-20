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
    let performAdd: Bool
    private let onDone: (_ product: ProductOpportunityDisplayable?) -> Void
    var product: ProductOpportunityDisplayable

    @Inject private var adapter: OpportunitiesAdapter

    @Published private(set) var totalPrice: Double = 0.0
    @Published var isSaving = false
    @Published var quantity: Int = 0
    @Published private(set) var totalPriceWithCurrency: String = ""

    private var cancellables = Set<AnyCancellable>()
    
    private enum Labels {
        static let productAddFail = MKLocalizedString("opprtunity.product.fail", comment: "Text to show when the product failed to add in the opportunity")
    }
    
    init(router: OpportunityProductDetailsRouter,
         opportunityID: String,
         performAdd: Bool,
         product: ProductOpportunityDisplayable,
         onDone: @escaping (_ product: ProductOpportunityDisplayable?) -> Void) {
        self.router = router
        self.opportunityID = opportunityID
        self.performAdd = performAdd
        self.product = product
        self.onDone = onDone
        self.quantity = product.getQuantity()
        self.listenToQuantity()
    }

    private func listenToQuantity() {
        self.$quantity
            .compactMap { [weak self] quantity -> String? in
                guard let product = self?.product else { return nil }
                return CurrencyConvertable(fractionalUnitAmount: quantity * (product.priceWithCurrency.fractionalUnitAmount),
                                           numberOfFractionalUnitsInMonetaryUnit: product.priceWithCurrency.numberOfFractionalUnitsInMonetaryUnit,
                                           currencyCode: product.priceWithCurrency.currencyCode!).toString()
                
            }
            .assign(to: &self.$totalPriceWithCurrency)
    }

    func logViewAnalytics() {
        Analytics.log(OpportunitiyProductDetailsViewedEvent())
    }
    
    @MainActor
    func addProductToOpprtunity() async {
        let product = ProductOpportunityDisplayable(id: self.product.id,
                                                    category: self.product.category,
                                                    department: self.product.department,
                                                    description: self.product.description,
                                                    imageURL: self.product.imageURL,
                                                    quantity: self.quantity,
                                                    sku: self.product.sku,
                                                    priceWithCurrency: self.product.priceWithCurrency)
        if !self.performAdd {
            self.onDone(product)
            return
            
        }
        self.isSaving = true
        do {
            defer {
                self.isSaving = false
            }
            _ = try await self.adapter.upsertProductsToOpportunity(opportunityID: self.opportunityID,
                                                                   products: [ProductAddDisplayable(sku: self.product.sku, quantity: self.quantity)]).value
            self.onDone(product)
        } catch {
            print(error)
            ToastView.show(text: Labels.productAddFail, style: .error)
        }
    }
}
