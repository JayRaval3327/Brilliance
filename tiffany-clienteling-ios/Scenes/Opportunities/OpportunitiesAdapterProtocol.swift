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
    func searchProduct(sku: String) -> AnyPublisher<Result<OpportunityProductDisplayable, ErrorDisplayable>, Error>
    func addSKUProduct(opportunityID: String, opportunityProducts: PutOpportunityProducts) -> Future<String, MaisonKit.ErrorDisplayable>
    func fetchOpportunityProducts(opportunityID: String) -> AnyPublisher<Result<OpportunityProductsDisplayable, ErrorDisplayable>, Error>
    func deleteOpportunity(opportunityID: String, clientID: String) -> Future<Void, ErrorDisplayable>
    func deleteProduct(opportunityID: String, productID: String) -> Future<Void, ErrorDisplayable>
}

extension NetworkAdapter: OpportunitiesAdapter {
    
    func fetchClientOpportunities(for clientID: String) -> AnyPublisher<Result<ClientOpportunitiesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        let publisher = self.updateclientOpportunities(for: clientID)
        return publisher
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
    
    func fetchOpportunityProducts(opportunityID: String) -> AnyPublisher<Result<OpportunityProductsDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        let publisher = updateOpportunityProducts(for: opportunityID)
        return publisher
            .mapToResultViewModel { result in
                switch result {
                case .success(let opportunity):
                    return OpportunityProductsDisplayable(products: opportunity.products ?? [])
                case .failure(let failure):
                    throw failure
                }
            }
    }
    
    func upsertOpportunity(clientID: String,
                           opportunityId: String?,
                           data: MaisonKit.AnyFormData) -> Future<String, MaisonKit.ErrorDisplayable> {
        
        if let opportunityId{
            return self.networking.opportunitiesControllerUpdateClient(opportunityId: opportunityId,
                                                                       validationOnly: nil,
                                                                       pageId: nil,
                                                                       acceptLanguage: nil,
                                                                       patchOrPostClient: ResourceFieldChange.createChanges(from: data.data))
            .mapToFutureViewModel {[weak self] _ in
                self?.updateclientOpportunities(for: clientID)
                return opportunityId
            }
        }
        return self.networking.clientControllerCreateOpportunity(clientId: clientID,
                                                                 validationOnly: nil,
                                                                 pageId: nil,
                                                                 acceptLanguage: nil,
                                                                 patchOrPostClient: ResourceFieldChange.createChanges(from: data.data))
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel {[weak self] response in
            self?.updateclientOpportunities(for: clientID)
            return response
        }
    }
    
    func deleteProduct(opportunityID: String, productID: String) -> Future<Void, ErrorDisplayable> {
        let publisher = self.networking.opportunitiesControllerDeleteProduct(opportunityId: opportunityID, opportunityProductId: productID)
        return publisher
            .unwrapDefaultSuccessResponse()
            .mapToFutureViewModel {[weak self]_ in
                self?.updateOpportunityProducts(for: opportunityID)
            }
    }
    
    func searchProduct(sku: String) -> AnyPublisher<Result<OpportunityProductDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        let publisher = self.getProduct(from: sku)
        
        return publisher
            .mapToResultViewModel { result in
                switch result{
                case .success(let product):
                    return OpportunityProductDisplayable(product: product)
                case .failure(let failure):
                    throw failure
                }
            }
    }
    
    func addSKUProduct(opportunityID: String,
                       opportunityProducts: PutOpportunityProducts) -> Future<String, MaisonKit.ErrorDisplayable> {
        return self.networking.opportunitiesControllerUpdateProducts(opportunityId: opportunityID,
                                                                     acceptLanguage: nil,
                                                                     body: opportunityProducts)
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel { response in
            return response.id
        }
    }
    
    private func buildSchemaPublisher(clientId: String,
                                      opportunityId: String?) -> AnyPublisher<FormSchema, Error> {
        if let opportunityId{
            return self.networking.opportunitiesControllerGetFormSchemaByResourceId(opportunityId: opportunityId,
                                                                                    acceptLanguage: nil)
            .unwrapDefaultSuccessResponse()
            .eraseToAnyPublisher()
        }
        return self.networking.opportunitiesControllerGetFormSchema(cRMFieldName: nil,
                                                                    searchValue: nil,
                                                                    acceptLanguage: nil)
        .unwrapDefaultSuccessResponse()
        .eraseToAnyPublisher()
    }
    
    
    @discardableResult
    func getProduct(from sku: String) -> AnyPublisher<Result<Product, ErrorDisplayable>, Never> {
        let publisher = networking.productsControllerScanProductBySKU(sku: sku)
            .unwrapDefaultSuccessResponse()
            .map { $0.data.result }
        return self.searchProductSKUStore.update(objectID: sku, from: publisher)
    }
    
    @discardableResult
    func updateclientOpportunities(for clientID: String) -> AnyPublisher<Result<ClientOpportunities, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .clientControllerFindOpportunitiesOne(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .map { $0.data.result }
        
        return self.clientOpportunitiesStore.update(objectID: clientID, from: publisher)
    }
    
    @discardableResult
    func updateOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<OpportunityProducts, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .opportunitiesControllerGetProducts(opportunityId: opportunityID,
                                                acceptLanguage: nil)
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
