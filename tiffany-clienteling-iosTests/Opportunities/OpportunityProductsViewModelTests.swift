//
//  OpportunityProductsViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 27/11/2023.
//

import XCTest
import Biodag
import Combine
import MaisonKit
@testable import tiffany_clienteling_ios

final class StubOpportunityProductsAdapter: OpportunitiesAdapter {
    func searchOpportunities(searchText: String) -> tiffany_clienteling_ios.OpportunitiesResultPublisher {
        fatalError()
    }
    
    func getOpportunities(selectedFilters: MaisonKit.AnyFormData?, selectedSort: MaisonKit.SelectedSortValue?) -> AnyPublisher<Result<tiffany_clienteling_ios.OpportunitiesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func getOpportunityForm(for clientID: String?, withOpportunityID opportunityId: String?) -> AnyPublisher<Result<MaisonKit.AnyFormWizardDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func fetchClientOpportunities(for clientID: String?) -> AnyPublisher<Result<[tiffany_clienteling_ios.OpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func upsertOpportunity(for clientID: String?, withOpportunityID opportunityId: String?, data: AnyFormData) -> Future<String, ErrorDisplayable> {
        fatalError()
    }

    func searchProduct(sku: String, opportunityID: String) -> AnyPublisher<Result<tiffany_clienteling_ios.ProductOpportunityDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        fatalError()
    }
    
    func upsertProductsToOpportunity(for opportunityID: String, withProducts products: [tiffany_clienteling_ios.ProductAddDisplayable]) -> Future<String, MaisonKit.ErrorDisplayable> {
        self._upsertProductsToOpportunity(opportunityID, products)
    }
    
    func fetchOpportunityProducts(for opportunityID: String) -> AnyPublisher<Result<[tiffany_clienteling_ios.ProductOpportunityDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        self._fetchOpportunityProducts(opportunityID)
    }
    
    func deleteOpportunity(for opportunityID: String, withClientID clientID: String?) -> Future<Void, MaisonKit.ErrorDisplayable> {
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
}

final class OpportunityProductsViewModelTests: XCTestCase {

    var adapter: StubOpportunitiesAdapter!
    var cancellables = Set<AnyCancellable>()
    override func setUpWithError() throws {
        self.adapter = StubOpportunitiesAdapter()
        let dependencies = DependencyResolver {
            Module { self.adapter as OpportunitiesAdapter }
        }
        dependencies.build()
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        self.adapter = nil
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testWhenChangingTheQuantityFromProductDetailsScreen_viewModelUpdatesAccordingly() {
        let router = TestOpportunityProductsRouter()
        let products: [ProductOpportunityDisplayable] = [
            .init(quantity: 4,
                  sku: UUID().uuidString,
                  priceWithCurrency: CurrencyConvertable(fractionalUnitAmount: 0, numberOfFractionalUnitsInMonetaryUnit: 0, currencyCode: "")),
            .init(sku: UUID().uuidString,
                  priceWithCurrency: CurrencyConvertable(fractionalUnitAmount: 0, numberOfFractionalUnitsInMonetaryUnit: 0, currencyCode: ""))
        ]
        let viewModel = OpportunitiyProductsViewModel(router: router, opportunityID: UUID().uuidString, products: products) { _ in } onCancel: {}
        router._pushToProductDetails = { product, _, onDone in
            onDone(ProductOpportunityDisplayable(quantity: 6,
                                                 sku: product.sku,
                                                 priceWithCurrency: product.priceWithCurrency))
        }
        viewModel.didSelectProduct(product: products[0])
        let expectation = self.expectation(description: "Product quantity listener")
        viewModel.$products
            .sink { products in
                XCTAssertEqual(products[0].getQuantity(), 6, "Product should have 6 quantity")
                expectation.fulfill()
            }
            .store(in: &self.cancellables)
        self.wait(for: [expectation], timeout: 1)
    }
}
