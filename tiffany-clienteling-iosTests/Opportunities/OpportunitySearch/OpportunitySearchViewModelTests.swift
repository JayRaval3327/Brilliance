//
//  OpportunitySearchViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 28/11/2023.
//

@testable import tiffany_clienteling_ios
import XCTest
import Combine
import Biodag
import CombineExpectations

// TODO: add core data tests

final class OpportunitySearchViewModelTests: XCTestCase {

    private var cancellables = Set<AnyCancellable>()
    private var adapter: StubOpportunitiesAdapter!
    
    override func setUpWithError() throws {
        self.adapter = StubOpportunitiesAdapter()
        let dependencies = DependencyResolver {
            Module { self.adapter as OpportunitiesAdapter }
        }
        dependencies.build()
    }

    override func tearDownWithError() throws {
        self.adapter = nil
    }

    func testWhenSearchQueryIsInvalid_resultsEmpty() {
        let router = TestOpportunitySearchRouter()
        self.adapter._searchOpportunities = { searchText in
            let opportunities = self.buildMockData()
            let results = opportunities.filter { $0.name.localizedStandardContains(searchText) }
            return TestsUtils.createPublisher(data: .success(results))
        }
        let viewModel = OpportunitySearchViewModel(router: router)
        viewModel.listenToSearchText()

        let expectation = self.expectation(description: "Opportunity search result sink listener")
        viewModel.$opportunities
            .dropFirst(2)
            .sink { result in
                guard let items = result.value else {
                    return XCTFail("items should not be `nil`")
                }
                XCTAssert(items.isEmpty)
                expectation.fulfill()
            }
            .store(in: &self.cancellables)
        viewModel.searchText = "asdsadasdads"
        self.wait(for: [expectation], timeout: 5)
    }

    func testWhenSearchQueryIsEmpty_resultStateIsWaiting() throws {
        self.setAdapterData(result: self.buildMockData())
        // 1. initial view model
        let viewModel = OpportunitySearchViewModel(router: TestOpportunitySearchRouter())
        viewModel.listenToSearchText()

        let recorder = viewModel.$opportunities.record()
        var next = try wait(for: recorder.next())
        // 2. test: dataSource == .waiting
        if case .waiting = next { } else {
            XCTFail("DataSource status should be .waiting")
        }
        // 3. searchText = "Te" (2 letters)
        viewModel.searchText = "Te"

        // 4. test: dataSource == .loading
        next = try wait(for: recorder.next())
        if case .loading = next { } else {
            XCTFail("DataSource status should be .loading")
        }
        // 5. test: dataSource == .found
        next = try wait(for: recorder.next())
        if case .found = next { } else {
            XCTFail("DataSource status should be .found")
        }

        // 6. searchText = "Test"
        viewModel.searchText = "Test"

        // 7. test: dataSource == .loading
        next = try wait(for: recorder.next())
        if case .loading = next { } else {
            XCTFail("DataSource status should be .loading")
        }
        // 8. test: dataSource == .found
        next = try wait(for: recorder.next())
        if case .found = next { } else {
            XCTFail("DataSource status should be .found")
        }

        // 9. searchText = "Tes"
        viewModel.searchText = "Tes"

        // 10. test: dataSource == .loading
        next = try wait(for: recorder.next())
        if case .loading = next { } else {
            XCTFail("DataSource status should be .loading")
        }
        // 10. test: dataSource == .found
        next = try wait(for: recorder.next())
        if case .found = next { } else {
            XCTFail("DataSource status should be .found")
        }

        // 11. searchText = "" (0 letters)
        viewModel.searchText = ""

        // 12. test: dataSource == .loading
        next = try wait(for: recorder.next())
        if case .loading = next { } else {
            XCTFail("DataSource status should be .loading")
        }
        // 13. test: dataSource == .waiting
        next = try wait(for: recorder.next())
        if case .waiting = next { } else {
            XCTFail("DataSource status should be .waiting")
        }
    }
    
    func setAdapterData(result: [OpportunityDisplayable]) {
        self.adapter._searchOpportunities = { _ in
            return TestsUtils.createPublisher(resolved: result)
        }
    }
    
    private func buildMockData() -> [OpportunityDisplayable] {
        return [
            OpportunityDisplayable(id: UUID().uuidString, amount: "", name: "Opportunity 1"),
            OpportunityDisplayable(id: UUID().uuidString, amount: "", name: "Opportunity 2"),
            OpportunityDisplayable(id: UUID().uuidString, amount: "", name: "Opportunity 3"),
            OpportunityDisplayable(id: UUID().uuidString, amount: "", name: "Opportunity 4"),
            OpportunityDisplayable(id: UUID().uuidString, amount: "", name: "Opportunity 5")
        ]
    }
}
