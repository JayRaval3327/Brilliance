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

    func getOpportunities(selectedFilters: AnyFormData?, selectedSort: MaisonKit.SelectedSortValue?) -> AnyPublisher<Result<OpportunitiesDisplayable, ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func getOpportunityDetailsForm(opportunityID: String) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        fatalError()
    }

    func getOpportunityEditForm(withOpportunityID opportunityId: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func searchOpportunities(searchText: String) -> OpportunitiesResultPublisher {
        return self._searchOpportunities(searchText)
    }

    func upsertOpportunity(for clientID: String?, withOpportunityID opportunityId: String?, data: AnyFormData) -> Future<String, ErrorDisplayable> {
        fatalError()
    }
    
    func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<ProductOpportunityDisplayable, ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func upsertProductsToOpportunity(for opportunityID: String, withProducts products: [ProductAddDisplayable]) -> Future<String, ErrorDisplayable> {
        self._upsertProductsToOpportunity(opportunityID, products)
    }
    
    func fetchOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<[ProductOpportunityDisplayable], ErrorDisplayable>, Error> {
        self._fetchOpportunityProducts(opportunityID)
    }
    
    func deleteOpportunity(for opportunityID: String, withClientID clientID: String?) -> Future<Void, ErrorDisplayable> {
        fatalError()
    }
    
    func updateOpportunities(for clientID: String?) {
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
