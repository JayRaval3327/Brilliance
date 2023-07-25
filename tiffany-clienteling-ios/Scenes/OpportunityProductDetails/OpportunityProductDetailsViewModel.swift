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
    private let onDone: () -> Void
    var product: ProductOpportunityDisplayable

    @Inject private var adapter: OpportunitiesAdapter

    @Published private(set) var totalPrice: Double = 0.0
    @Published var isSaving = false
    @Published var quantity: Int = 0
    @Published var totalPriceWithCurrency: String = ""

    private var cancellables = Set<AnyCancellable>()

    enum AddResult {
        case save(success: Bool)
    }
    
    private enum Labels {
        static let productAddFail = MKLocalizedString("opprtunity.product.fail", comment: "Text to show when the product failed to add in the opportunity")
    }
    
    init(router: OpportunityProductDetailsRouter,
         opportunityID: String,
         product: ProductOpportunityDisplayable,
         onDone: @escaping () -> Void) {
        self.router = router
        self.opportunityID = opportunityID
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

    @MainActor
    func addProductToOpprtunity() async {
        self.isSaving = true
        do {
            defer {
                self.isSaving = false
            }
            _ = try await self.adapter.upsertProductsToOpportunity(opportunityID: self.opportunityID,
                                                                   products: [ProductAddDisplayable(id: self.product.id,
                                                                                                    sku: self.product.sku,
                                                                                                    quantity: self.quantity)]).value
            self.onDone()
        } catch {
            self.isSaving = false
            print(error)
            ToastView.show(text: Labels.productAddFail, style: .error)
        }
    }
}
