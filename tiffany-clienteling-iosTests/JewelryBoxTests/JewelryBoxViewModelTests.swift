//
//  JewelryBoxViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 27/11/2023.
//

@testable import tiffany_clienteling_ios
import XCTest
import MaisonKit
import Biodag
import Combine

final class StubJewelryBoxAdapter: JewelryBoxAdapter {
    func getStatsForClient(clientID: String) async throws -> SpendingBreakdownDisplayable {
        return await self._getStatsForClient(clientID)
    }
    
    func getAllPurchasesForClient(clientID: String) async throws -> [JewelryBoxOrderDisplayable] {
        return await self._getAllPurchasesForClient(clientID)
    }
    
    var _getAllPurchasesForClient: (String) async -> [JewelryBoxOrderDisplayable] = { _ in
        fatalError()
    }
    var _getStatsForClient: (String) async -> SpendingBreakdownDisplayable = { _ in
        fatalError()
    }
}

final class JewelryBoxViewModelTests: XCTestCase {
    var adapter: StubJewelryBoxAdapter!
    private var cancellables = Set<AnyCancellable>()
    override func setUpWithError() throws {
        self.adapter = StubJewelryBoxAdapter()
        let dependencies = DependencyResolver {
            Module { self.adapter as JewelryBoxAdapter }
        }
        dependencies.build()
    }

    override func tearDownWithError() throws {
        self.adapter = nil
    }
    
    let createDate: (Int, Int, Int) -> Date? = { day, month, year in
        let components = DateComponents(calendar: .current, year: year, month: month, day: day)
        return components.date
    }

    func testWhenSelectedFiltersAreNilThePurchasesAreEqualToOriginalData() {
        let originalPurchases = self.getMockPurchases()
        self.adapter._getAllPurchasesForClient = { _ in return originalPurchases }
        self.adapter._getStatsForClient = { _ in return SpendingBreakdownDisplayable(cards: []) }
        let returnedFilters = JewelryBoxFilterData(startDate: nil, endDate: nil)
        let router = TestJewelryBoxRouter()
        router.returnedFilterData = returnedFilters
        let viewModel = JewelryBoxViewModel(clientID: UUID().uuidString, router: router)
        let originalIds = originalPurchases.map { $0.id }
        let expectation = self.expectation(description: "listen to purchases")
        viewModel.$purchases
            .compactMap(\.value)
            .dropFirst()
            .sink { purchases in
                let filteredIds = purchases.map(\.id)
                XCTAssertEqual(filteredIds, originalIds)
                expectation.fulfill()
            }
            .store(in: &self.cancellables)
        viewModel.fetchAllData()
        viewModel.openFilterScreen()
        self.wait(for: [expectation], timeout: 1)
    }
    
    func testWhenSelectedFiltersThePurchasesAreFilteredCorrectly() {
        self.adapter._getAllPurchasesForClient = { _ in return self.getMockPurchases() }
        self.adapter._getStatsForClient = { _ in return SpendingBreakdownDisplayable(cards: []) }
        let returnedFilters = JewelryBoxFilterData(startDate: self.createDate(10, 10, 2023), endDate: .now)
        let router = TestJewelryBoxRouter()
        router.returnedFilterData = returnedFilters
        let viewModel = JewelryBoxViewModel(clientID: UUID().uuidString, router: router)
        let expectation = self.expectation(description: "listen to purchases")
        viewModel.$purchases
            .compactMap(\.value)
            .dropFirst()
            .sink { purchases in
                let count = purchases.count
                XCTAssertEqual(count, 2)
                expectation.fulfill()
            }
            .store(in: &self.cancellables)
        viewModel.fetchAllData()
        viewModel.openFilterScreen()
        self.wait(for: [expectation], timeout: 1)
    }
    
    func testWhenSelectedFiltersHaveDateOutsideOfRangeThePurchasesAreEmpty() {
        self.adapter._getAllPurchasesForClient = { _ in return self.getMockPurchases() }
        self.adapter._getStatsForClient = { _ in return SpendingBreakdownDisplayable(cards: []) }
        let returnedFilters = JewelryBoxFilterData(startDate: self.createDate(1, 10, 2023),
                                                   endDate: self.createDate(8, 10, 2023))
        let router = TestJewelryBoxRouter()
        router.returnedFilterData = returnedFilters
        let viewModel = JewelryBoxViewModel(clientID: UUID().uuidString, router: router)
        let expectation = self.expectation(description: "listen to purchases")
        viewModel.$purchases
            .compactMap(\.value)
            .dropFirst()
            .sink { purchases in
                XCTAssertTrue(purchases.isEmpty, "Purchases should be empty when dates are not in filters range")
                expectation.fulfill()
            }
            .store(in: &self.cancellables)
        viewModel.fetchAllData()
        viewModel.openFilterScreen()
        self.wait(for: [expectation], timeout: 1)
    }

    private func getMockPurchases() -> [JewelryBoxOrderDisplayable] {
        return [
            self.createPurchase(date: createDate(10, 10, 2023)),
            self.createPurchase(date: createDate(11, 10, 2023)),
            self.createPurchase(date: createDate(8, 8, 2023)),
            self.createPurchase(date: createDate(1, 1, 2018))
        ]
    }

    func createPurchase(date: Date?) -> JewelryBoxOrderDisplayable {
        return .init(id: UUID().uuidString,
                     sku: UUID().uuidString,
                     title: UUID().uuidString,
                     productImage: nil,
                     date: date)
    }
}
