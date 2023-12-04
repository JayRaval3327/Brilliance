//
//  OpportunitiesViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Jay Raval on 2023-12-01.
//

import XCTest
import MaisonKit
import Combine
import Biodag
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
    
    var _fetchClientOpportunities: (String?) -> AnyPublisher<Result<[OpportunityDisplayable], ErrorDisplayable>, Error> = { _ in
        fatalError()
    }
}

final class OpportunitiesViewModelTests: XCTestCase {
    
    var adapter: StubOpportunitiesAdapter!
    private var cancellables = Set<AnyCancellable>()
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        self.adapter = StubOpportunitiesAdapter()
        let dependency = DependencyResolver {
            Module{ self.adapter as OpportunitiesAdapter }
        }
        dependency.build()
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        self.adapter = nil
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
        let viewModel = OpportunitiesViewModel(router: router, clientId: UUID().uuidString)
        let returnedFilterData = OpportunitiesFilterData(type: "Record Type",
                                                         startDate: DateContext(date: Calendar.current.date(byAdding: .month, value: -3, to: Date())!, isDateOnly: true),
                                                         endDate: DateContext(date: Date(), isDateOnly: true),
                                                         hasProducts: true)
        router.returnedFilterData = returnedFilterData
//        let expectation = self.expectation(description: "listern to opportunities")
        self.adapter._fetchClientOpportunities = { _ in
            return Just(Result.success(self.getMockOpportunities())).setFailureType(to: Error.self).eraseToAnyPublisher()
        }
        viewModel.$clientOpportunities
            .sink { result in
                print("result")
                print(result)
            }
            .store(in: &cancellables)
    }
    
    private func getMockOpportunities() -> [OpportunityDisplayable] {
        return  [
            self.createOpportunity(date: Calendar.current.date(byAdding: .month, value: -2, to: Date())!),
            self.createOpportunity(date: Calendar.current.date(byAdding: .month, value: -1, to: Date())!),
            self.createOpportunity(date: Date())
        ].map(OpportunityDisplayable.init)
    }
    
    private func createOpportunity(date: Date) -> ClientOpportunity {
        return .init(closeDate: UTCDate(value: date), id: UUID().uuidString, name: UUID().uuidString)
    }
    
}
