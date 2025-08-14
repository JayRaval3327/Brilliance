//
//  OpportunitiesViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Jay Raval on 2023-11-29.
//

import Foundation
import XCTest
import Combine
import MaisonKit
@testable import tiffany_clienteling_ios


final class StubOpportunitiesAdapter: OpportunitiesAdapter {
    func fetchClientOpportunities(for clientID: String?) -> AnyPublisher<Result<[tiffany_clienteling_ios.OpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        self._fetchOpportunities(clientID)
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
        fatalError()
    }
    
    func fetchOpportunityProducts(opportunityID: String) -> AnyPublisher<Result<[tiffany_clienteling_ios.ProductOpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func deleteOpportunity(opportunityID: String, clientID: String?) -> Future<Void, MaisonKit.ErrorDisplayable> {
        fatalError()
    }
    
    func updateOpportunities(clientID: String?) {
        fatalError()
    }
    
    var _fetchOpportunities: (String?) -> AnyPublisher<Result<[OpportunityDisplayable], ErrorDisplayable>, Error> = { _ in
        fatalError()
    }
}


final class OpportunitiesViewModelTests: XCTestCase {
    
    override func setUpWithError() throws {
        
    }
    
    override func tearDownWithError() throws {
        
    }
    
}
