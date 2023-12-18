//
//  OpportunitiesDisplayable+Extensions.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 13/12/2023.
//

import Foundation
import MaisonKit

protocol ProductConvertable {
    var category: String? { get }
    var department: Double? { get }
    var productDescription: String { get }
    var imageURL: String? { get }
    var price: Price { get }
    var sku: String { get }
    var productQuantity: Int { get }
}

extension Product: ProductConvertable {
    var productDescription: String { self.description  }
    var productQuantity: Int { self.quantity ?? 1 }
}

extension OpportunityProduct: ProductConvertable {
    var productDescription: String { self.description ?? "" }
    var price: Price { self.unitPrice }
    var productQuantity: Int { self.quantity }
}

extension ProductOpportunityDisplayable {
    init(from product: ProductConvertable) {
        self.init(
            category: product.category,
            department: product.department,
            description: product.productDescription,
            imageURL: product.imageURL,
            quantity: product.productQuantity,
            sku: product.sku,
            priceWithCurrency: CurrencyConvertable(from: product.price)
        )
    }
}

extension OpportunityDisplayable {
    init(from opportunity: ClientOpportunity) {
        var menuActions: [MenuAction] = []
        if let client = opportunity.client {
            if client.isContactable {
                menuActions.append(.outreachMenuAction(clientId: client.id))
            }
            menuActions.append(.client360Action(clientID: client.id))
        }
        let assets = opportunity.skuImages?.compactMap(ImageSource.init)
        self.init(id: opportunity.id,
                  tag: MKLocalizedStringOptional(opportunity.stageName, comment: ""),
                  amount: opportunity.amount.toString(),
                  name: opportunity.name,
                  client: opportunity.client,
                  type: MKLocalizedStringOptional(opportunity.type, comment: ""),
                  quickActions: menuActions,
                  assets: assets ?? [],
                  closeDate: opportunity.closeDate.value)
    }
}

extension OpportunitiesDisplayable {
    init(from response: ClientOpportunities) {
        let opportunities = response.opportunities.map(OpportunityDisplayable.init)
        let formSections = response.filters ?? []
        let filterPage = GenericForm.Page(id: UUID().uuidString, sections: formSections.map(GenericForm.Section.init))
        let sortItems: [SortItem]? = response.sort.map { $0.availableSorts.reduce(into: []) {
            $0.append(.init(from: $1, order: .asc))
            $0.append(.init(from: $1, order: .desc))
        }}
        let selectedSortValue = response.sort?.selectedSort.map { SelectedSortValue(from: $0.key,
                                                                                    order: $0.order) }
        self.init(opportunities: opportunities,
                  sortItems: sortItems,
                  selectedSortValue: selectedSortValue,
                  filterForm: DynamicFormDisplayable(page: filterPage, data: AnyFormData(data: formSections.formFieldAsDynamicData)))
    }
}

extension ImageSource {
    init?(from urlString: String) {
        guard let url = URL(string: urlString) else { return nil }
        self = .url(url)
    }
}
