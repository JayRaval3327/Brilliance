//
//  OpportunitiesViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Jay Raval on 2023-12-01.
//

import XCTest
import MaisonKit
import Combine
@testable import tiffany_clienteling_ios

final class StubOpportunitiesAdapter: OpportunitiesAdapter {
    func fetchClientOpportunities(for clientID: String?) -> AnyPublisher<Result<[tiffany_clienteling_ios.OpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        self._fetchClientOpportunities(clientID)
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
    
    private var _fetchClientOpportunities: (String?) -> AnyPublisher<Result<[OpportunityDisplayable], ErrorDisplayable>, Error> = { _ in
        fatalError()
    }
}

final class OpportunitiesViewModelTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }
    
    @MainActor 
    func testWhenChangingTheSortingFromOpportunitiesScreen_viewModelUpdatesAccordingly() {
        let router = TestOpportunitiesRouter()
        let viewModel = OpportunitiesViewModel(router: router, clientId: "30319575")
        router._presentOpportunitiesFilterScreen = { _, onDone in
            onDone(OpportunitiesFilterData(startDate: DateContext(date: Calendar.current.date(byAdding: .month, value: -3, to: Date())!, isDateOnly: true),
                                          endDate: DateContext(date: Date(), isDateOnly: true)))
        }
        
        viewModel.filterOpportunities(filterData: )
    }

}
