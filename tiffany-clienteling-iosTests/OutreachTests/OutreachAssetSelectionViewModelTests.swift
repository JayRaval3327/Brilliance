//
//  OutreachAssetSelectionViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 22/11/2023.
//

import XCTest
//import tiffany_clienteling_ios
@testable import tiffany_clienteling_ios
import MaisonKit
import Combine
import Biodag

final class StubAssetSelectionAdapter: AssetSelectionAdapter {
    var _getAssetLibrary: () -> AnyPublisher<Result<tiffany_clienteling_ios.AssetsDisplayable, MaisonKit.ErrorDisplayable>, Error> = {
        fatalError()
    }
    
    func getAssetLibrary() -> AnyPublisher<Result<tiffany_clienteling_ios.AssetsDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return self._getAssetLibrary()
    }
}


final class OutreachAssetSelectionViewModelTests: XCTestCase {

    var adapter: StubAssetSelectionAdapter!
    override func setUpWithError() throws {
        self.adapter = StubAssetSelectionAdapter()
        let dependencies = DependencyResolver {
            Module { self.adapter as AssetSelectionAdapter }
        }
        dependencies.build()
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        self.adapter = nil
    }

    func testDidSelectAsset() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
//        let assetURL = URL(string: "https://example.com")
//        self.adapter._getAssetLibrary = { return Just(.success(.init(assets: [], selectedAssetsIds: []))).setFailureType(to: Error.self).eraseToAnyPublisher() }
//        let viewModel = OutreachAssetSelectionViewModel { url in
//            XCTAssertEqual(url, <#T##expression2: Equatable##Equatable#>, <#T##message: String##String#>)
//        }
//        viewModel.didSelect(item: .init(id: UUID().uuidString, asset: .image(source: .url(assetURL))))
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}
