//
//  OpportunitiesAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Foundation
import MaisonKit
import Combine

protocol OpportunitiesAdapter {
    func fetchClientOpportunities(for clientID: String) -> AnyPublisher<Result<ClientOpportunitiesDisplayable, ErrorDisplayable>, Error>
    func getOpprtunityForm(clientId: String, opportunityId: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error>
    func upsertOpportunity(clientID: String, opportunityId: String?, data: AnyFormData) -> Future<String, ErrorDisplayable>
    func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<ProductOpportunityDisplayable, ErrorDisplayable>, Error>
    func upsertProductsToOpportunity(opportunityID: String, products: [ProductAddDisplayable]) -> Future<String, MaisonKit.ErrorDisplayable>
    func fetchOpportunityProducts(opportunityID: String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], ErrorDisplayable>, Error>
    func deleteOpportunity(opportunityID: String, clientID: String) -> Future<Void, ErrorDisplayable>
}

extension NetworkAdapter: OpportunitiesAdapter {

    func fetchClientOpportunities(for clientID: String) -> AnyPublisher<Result<ClientOpportunitiesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return self.updateclientOpportunities(for: clientID)
            .mapToResultViewModel { result in
                switch result {
                case .success(let opportunity):
                    return ClientOpportunitiesDisplayable(opportunities: opportunity.opportunities ?? [])
                case .failure(let failure):
                    throw failure
                }
            }
    }
    
    func getOpprtunityForm(clientId: String,
                           opportunityId: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        self.buildSchemaPublisher(clientId: clientId, opportunityId: opportunityId)
            .mapToResultViewModel { schema in
                
                
                print(schema)
                let pages: [GenericForm.Page<AnyFormData>] = schema.pages.map { page in
                    var genericPage = GenericForm.Page(page: page)
                    
                    genericPage.sections.second?.fields
//                    print(page.sections)
//                    print(GenericForm.Page(page: page))
                    return GenericForm.Page(page: page)
                }
                
                if clientId.isEmpty{
                    let items = [
                        "Loaded! \(UUID().uuidString.prefix(4))",
                        "New! \(UUID().uuidString.prefix(4))"
                    ].map { SelectionListItem(id: $0, title: $0) }
//                    pages.insert(GenericForm.Field.inlineSingleSelection(id: "clientName",
//                                                                        title: "Select reloaded",
//                                                                        items: items,
//                                                                        keyPath: \AnyFormData.loadableSection2), at: 0)
//                    page.replaceField(withID: fieldID, with: GenericForm.Field.inlineSingleSelection(id: fieldID,
//                                                                                                     title: "Select reloaded",
//                                                                                                     items: items,
//                                                                                                     keyPath: \AnyFormData.loadableSection2))
                }
                
                return AnyFormWizardDisplayable(
                    structure: GenericForm.Structure(pages: schema.pages.map(GenericForm.Page.init),
                                                     rules: .create(schema: schema)),
                    data: AnyFormData(data: schema.formFieldsAsDynamicData)
                )
            }
    }
    
    func deleteOpportunity(opportunityID: String, clientID: String) -> Future<Void, MaisonKit.ErrorDisplayable> {
        let publisher = self.networking.opportunitiesControllerDeleteOpportunity(opportunityId: opportunityID)
        return publisher
            .unwrapDefaultSuccessResponse()
            .mapToFutureViewModel {[weak self]_ in
                self?.updateclientOpportunities(for: clientID)
            }
    }
    
    func fetchOpportunityProducts(opportunityID: String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], ErrorDisplayable>, Error> {
        return updateOpportunityProducts(for: opportunityID)
            .mapToResultViewModel { result in
                switch result {
                case .success(let opportunity):
                    return opportunity.products?.map { product in
                        return ProductOpportunityDisplayable(id: product.id,
                                                             category: product.category,
                                                             department: product.department,
                                                             description: product.description,
                                                             imageURL: product.imageURL,
                                                             quantity: product.quantity,
                                                             sku: product.sku,
                                                             priceWithCurrency: CurrencyConvertable(from: product.unitPrice))
                    } ?? []
                case .failure(let failure):
                    throw failure
                }
            }
    }
    
    func upsertOpportunity(clientID: String,
                           opportunityId: String?,
                           data: MaisonKit.AnyFormData) -> Future<String, MaisonKit.ErrorDisplayable> {
        
        if let opportunityId {
            return self.networking.opportunitiesControllerUpdateClient(opportunityId: opportunityId,
                                                                       validationOnly: nil,
                                                                       pageId: nil,
                                                                       acceptLanguage: self.currentAcceptLanguageHeaderValue,
                                                                       patchOrPostClient: ResourceFieldChange.createChanges(from: data.data))
            .mapToFutureViewModel {[weak self] _ in
                self?.updateclientOpportunities(for: clientID)
                return opportunityId
            }
        }
        return self.networking.clientControllerCreateOpportunity(clientId: clientID,
                                                                 validationOnly: nil,
                                                                 pageId: nil,
                                                                 acceptLanguage: self.currentAcceptLanguageHeaderValue,
                                                                 patchOrPostClient: ResourceFieldChange.createChanges(from: data.data))
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel {[weak self] response in
            self?.updateclientOpportunities(for: clientID)
            return response
        }
    }
    
    func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<ProductOpportunityDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        self.getProduct(for: sku, opportunityID: opportunityID)
            .mapToResultViewModel { result in
                switch result {
                case .success(let product):
                    return ProductOpportunityDisplayable(
                        category: product.category,
                        department: product.department,
                        description: product.description,
                        imageURL: product.imageURL,
                        quantity: product.quantity ?? 1,
                        sku: product.sku,
                        priceWithCurrency: CurrencyConvertable(from: product.price)
                    )
                case .failure(let failure):
                    throw failure
                }
            }
    }
    
    func upsertProductsToOpportunity(opportunityID: String, products: [ProductAddDisplayable]) -> Future<String, ErrorDisplayable> {
        return self.networking.opportunitiesControllerUpdateProducts(opportunityId: opportunityID,
                                                                     acceptLanguage: self.currentAcceptLanguageHeaderValue,
                                                                     body: products.map { UpdateProduct(id: $0.id, quantity: $0.quantity, sku: $0.sku) })
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel {[weak self] response in
            self?.updateOpportunityProducts(for: opportunityID)
            return response.id
        }
    }
    
    private func buildSchemaPublisher(clientId: String,
                                      opportunityId: String?) -> AnyPublisher<FormSchema, Error> {
        if let opportunityId {
            return self.networking.opportunitiesControllerGetFormSchemaByResourceId(opportunityId: opportunityId,
                                                                                    acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
            .eraseToAnyPublisher()
        }
        return self.networking.opportunitiesControllerGetFormSchema(cRMFieldName: nil,
                                                                    searchValue: nil,
                                                                    acceptLanguage: self.currentAcceptLanguageHeaderValue)
        .unwrapDefaultSuccessResponse()
        .eraseToAnyPublisher()
    }
    
    private func getProduct(for sku: String, opportunityID: String) -> AnyPublisher<Result<Product, ErrorDisplayable>, Never> {
        let publisher = networking.productsControllerScanProductBySKU(sku: sku, opportunityId: opportunityID)
            .unwrapDefaultSuccessResponse()
            .map { $0.data.result }
        return self.searchProductSKUStore.update(objectID: sku, from: publisher)
    }
    
    @discardableResult
    private func updateclientOpportunities(for clientID: String) -> AnyPublisher<Result<ClientOpportunities, ErrorDisplayable>, Never> {
        if clientID.isEmpty{
            let publisher = self.networking
                .opportunityControllerFindOpportunities()
                .unwrapDefaultSuccessResponse()
                .map { $0.data.result }
            
            return self.clientOpportunitiesStore.update(objectID: clientID, from: publisher)
        }
        let publisher = self.networking
            .clientControllerFindOpportunitiesOne(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .map { $0.data.result }
        
        return self.clientOpportunitiesStore.update(objectID: clientID, from: publisher)
    }
    
    @discardableResult
    private func updateOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<OpportunityProducts, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .opportunitiesControllerGetProducts(opportunityId: opportunityID,
                                                acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
            .map { $0 }
        
        return self.clientOpportunityProductsStore.update(objectID: opportunityID, from: publisher)
    }
}

extension Publisher where Output == ClientControllerCreateOpportunityResponses {
    func unwrapDefaultSuccessResponse() -> Publishers.TryMap<Self, String> {
        self.tryMap { response in
            switch response {
            case .status201(let value):
                return value.id
            default:
                throw DefaultAPIError()
            }
        }
    }
}

extension CurrencyConvertable {
    init(from price: Price) {
        self.init(fractionalUnitAmount: price.value, numberOfFractionalUnitsInMonetaryUnit: price.divisor, currencyCode: price.currency)
    }
}


//public extension GenericForm.Section {
//    mutating func insertField(withID fieldID: FieldID, withField newField: GenericForm.Field<Object>) {
//        guard let index = self.fields.firstIndex(where: { $0.id == fieldID }) else { return }
//        self.fields[index] = newField
//    }
//}
