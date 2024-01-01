//
//  OpportunitiesAdapterProtocol.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 18/12/2023.
//

import Foundation
import Combine
import MaisonKit

typealias OpportunitiesResultPublisher = AnyPublisher<Result<[OpportunityDisplayable], ErrorDisplayable>, Error>

protocol OpportunitiesAdapter {
    func getOpportunities(selectedFilters: AnyFormData?, selectedSort: SelectedSortValue?) -> AnyPublisher<Result<OpportunitiesDisplayable, ErrorDisplayable>, Error>
    func getOpportunityDetailsForm(opportunityID: String) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error>
    func getOpportunityEditForm(withOpportunityID opportunityId: String?, fromClient360: Bool) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error>
    func upsertOpportunity(for clientID: String, withOpportunityID opportunityId: String?, data: AnyFormData) -> Future<String, ErrorDisplayable>
    func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<ProductOpportunityDisplayable, ErrorDisplayable>, Error>
    func upsertProductsToOpportunity(for opportunityID: String, withProducts products: [ProductAddDisplayable]) -> Future<String, MaisonKit.ErrorDisplayable>
    func fetchOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], ErrorDisplayable>, Error>
    func deleteOpportunity(for opportunityID: String, withClientID clientID: String?) -> Future<Void, ErrorDisplayable>
    func updateOpportunities(for clientID: String?)
    func searchOpportunities(searchText: String) -> OpportunitiesResultPublisher
}

extension OpportunitiesAdapter {
    func getOpportunityDetailsForm(opportunityID: String) -> AnyPublisher<Result<MaisonKit.AnyFormWizardDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func getOpportunities(selectedFilters: MaisonKit.AnyFormData?,
                          selectedSort: MaisonKit.SelectedSortValue?) -> AnyPublisher<Result<OpportunitiesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func getOpportunityForm(for clientID: String?, withOpportunityID opportunityId: String?) -> AnyPublisher<Result<MaisonKit.AnyFormWizardDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func getOpportunityEditForm(withOpportunityID opportunityId: String?, fromClient360: Bool) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }

    func upsertOpportunity(for clientID: String, withOpportunityID opportunityId: String?, data: MaisonKit.AnyFormData) -> Future<String, MaisonKit.ErrorDisplayable> {
        Future { $0(.failure(.emptyResult)) }
    }
    
    func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<ProductOpportunityDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func upsertProductsToOpportunity(for opportunityID: String, withProducts products: [ProductAddDisplayable]) -> Future<String, MaisonKit.ErrorDisplayable> {
        Future { $0(.failure(.emptyResult)) }
    }
    
    func fetchOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func deleteOpportunity(for opportunityID: String, withClientID clientID: String?) -> Future<Void, MaisonKit.ErrorDisplayable> {
        Future { $0(.failure(.emptyResult)) }
    }
    
    func updateOpportunities(for clientID: String?) {}
    
    func searchOpportunities(searchText: String) -> OpportunitiesResultPublisher {
        return Just(.success(.loading))
            .delay(for: .seconds(1), scheduler: DispatchQueue.main)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
