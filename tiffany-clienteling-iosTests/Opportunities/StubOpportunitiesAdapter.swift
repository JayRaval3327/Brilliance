//
//  StubOpportunitiesAdapter.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 28/11/2023.
//

@testable import tiffany_clienteling_ios
import Foundation
import MaisonKit
import Combine

final class StubOpportunitiesAdapter: OpportunitiesAdapter {
    func searchOpportunities(searchText: String) -> tiffany_clienteling_ios.OpportunitiesResultPublisher {
        return self._searchOpportunities(searchText)
    }
    
    func fetchClientOpportunities(for clientID: String?) -> AnyPublisher<Result<[tiffany_clienteling_ios.OpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func getOpprtunityForm(clientID: String?, opportunityId: String?) -> AnyPublisher<Result<MaisonKit.AnyFormWizardDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func upsertOpportunity(clientID: String?, opportunityId: String?, data: MaisonKit.AnyFormData) -> Future<String, MaisonKit.ErrorDisplayable> {
        fatalError()
    }
    
    func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<tiffany_clienteling_ios.ProductOpportunityDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func upsertProductsToOpportunity(opportunityID: String, products: [tiffany_clienteling_ios.ProductAddDisplayable]) -> Future<String, MaisonKit.ErrorDisplayable> {
        self._upsertProductsToOpportunity(opportunityID, products)
    }
    
    func fetchOpportunityProducts(opportunityID: String) -> AnyPublisher<Result<[tiffany_clienteling_ios.ProductOpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        self._fetchOpportunityProducts(opportunityID)
    }
    
    func deleteOpportunity(opportunityID: String, clientID: String?) -> Future<Void, MaisonKit.ErrorDisplayable> {
        fatalError()
    }
    
    func updateOpportunities(clientID: String?) {
        fatalError()
    }
    
    var _upsertProductsToOpportunity: (String, [ProductAddDisplayable]) -> Future<String, ErrorDisplayable> = { _, _ in
        fatalError()
    }
    
    var _fetchOpportunityProducts: (String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], ErrorDisplayable>, Error> = { _ in
        fatalError()
    }
    var _searchOpportunities: (String) -> OpportunitiesResultPublisher = { _ in
        fatalError()
    }
}
