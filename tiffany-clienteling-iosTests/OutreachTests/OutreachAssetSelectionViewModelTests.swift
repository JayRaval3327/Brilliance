//
//  OutreachAssetSelectionViewModelTests.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 22/11/2023.
//

import XCTest
import MaisonKit
import Combine
import Biodag
@testable import tiffany_clienteling_ios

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
        self.adapter = nil
    }
    
    func testOnDoneReturnsTheRightSelectedAsset() throws {
        let assetURL = URL(string: "https://example.com")!
        let asset = AssetsItem(id: UUID().uuidString, asset: .image(source: .url(assetURL)))
        self.adapter._getAssetLibrary = {
            return TestsUtils.createPublisher(resolved: AssetsDisplayable(assets: [asset], selectedAssetsIds: []))
        }
        let expectation = self.expectation(description: "Outreach Asset Selection Closure")
        let viewModel = OutreachAssetSelectionViewModel(onDone: { selectedAssets in
            guard let selectedAssetURL = selectedAssets.first?.assetURL else {
                XCTFail("Asset should not be `nil`")
                return
            }
            XCTAssertEqual(selectedAssetURL, assetURL)
            expectation.fulfill()
        })
        viewModel.fetchAssets()
        viewModel.didSelect(item: asset)
        viewModel.didTapNext()
        self.wait(for: [expectation], timeout: 1)
    }
    
    func testWhenNoneSelectedReturnsEmptyArray() throws {
        let assetURL = URL(string: "https://example.com")!
        let asset = AssetsItem(id: UUID().uuidString, asset: .image(source: .url(assetURL)))
        self.adapter._getAssetLibrary = {
            return TestsUtils.createPublisher(resolved: AssetsDisplayable(assets: [asset], selectedAssetsIds: []))
        }
        let expectation = self.expectation(description: "Outreach Asset Selection Closure")
        let viewModel = OutreachAssetSelectionViewModel(onDone: { selectedAssets in
            XCTAssertTrue(selectedAssets.isEmpty)
            expectation.fulfill()
        })
        viewModel.fetchAssets()
        viewModel.didTapNext()
        self.wait(for: [expectation], timeout: 1)
    }
    
    func testWhenSelectedCheckboxReturnsEmptyArray() throws {
        let assetURL = URL(string: "https://example.com")!
        let asset = AssetsItem(id: UUID().uuidString, asset: .image(source: .url(assetURL)))
        self.adapter._getAssetLibrary = {
            return TestsUtils.createPublisher(resolved: AssetsDisplayable(assets: [asset], selectedAssetsIds: []))
        }
        let expectation = self.expectation(description: "Outreach Asset Selection Closure")
        let viewModel = OutreachAssetSelectionViewModel(onDone: { selectedAssets in
            XCTAssertTrue(selectedAssets.isEmpty)
            expectation.fulfill()
        })
        viewModel.fetchAssets()
        viewModel.didSelect(item: asset)
        viewModel.assetsToggledOff = true
        viewModel.didTapNext()
        self.wait(for: [expectation], timeout: 1)
    }
}
