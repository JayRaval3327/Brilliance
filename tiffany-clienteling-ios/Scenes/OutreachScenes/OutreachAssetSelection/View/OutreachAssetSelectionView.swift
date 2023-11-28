// 
//  OutreachAssetSelectionView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/05/2023.
//

import SwiftUI
import MaisonKitUI
import MaisonKit
import StylableSwiftUI

struct OutreachAssetSelectionView: View {

    @ObservedObject private var viewModel: OutreachAssetSelectionViewModel

    init(viewModel: OutreachAssetSelectionViewModel) {
        self.viewModel = viewModel
    }
    
    private enum Constants {
        static let itemsSpacing: CGFloat = 10
        static let checkBoxIdentifier = "icon-radio"
    }

    private enum Labels {
        static let headerTitle = MKLocalizedString("asset-selection.header.title", comment: "Header title for the asset selection view")
        static let headerSubtitle = MKLocalizedString("asset-selection.header.subtitle", comment: "Header subtitle for the asset selection view")
        static let noAssetCheckboxTitle = MKLocalizedString("asset-selection.check-box.title", comment: "The title for the checkbox in the asset selection view")
        static let noAssetCheckboxSubtitle = MKLocalizedString("asset-selection.check-box.subtitle", comment: "The subtitle for the checkbox in the asset selection view")
    }
    
    var body: some View {
        VStack(spacing: 0) {
            OutreachHeaderView(title: Labels.headerTitle, subtitle: Labels.headerSubtitle)
            self.buildAssetToggle()
            self.buildAssetSelection()
        }
        .edgesIgnoringSafeArea(.bottom)
    }
    
    private func buildAssetSelection() -> some View {
        ResultStateViewBuilder(result: self.viewModel.assets)
            .setLoadingView {
                self.buildAssets(displayable: .loadingDisplayable)
            }
            .buildContent(self.buildAssets)
            .padding()
    }
    
//    private func buildLoadingView() -> some View {
//        let columns: [GridItem] = Array(repeating: .init(.flexible()), count: 2)
//        LazyVGrid(columns: columns, spacing: Constants.itemsSpacing) {
//            ForEach(AssetsDisplayable.loadingDisplayable.assets) { item in
//                self.buildAsset(item: item, width: smallAssetSize.width, height: smallAssetSize.height)
//            }
//        }
//    }
//    
    private func buildAssetToggle() -> some View {
        FormTypeToggle(value: self.$viewModel.assetsToggledOff,
                       icon: nil,
                       title: Labels.noAssetCheckboxTitle,
                       badge: nil,
                       subtitle: Labels.noAssetCheckboxSubtitle,
                       trailingIcon: nil)
        .formTypeToggleStyle(.checkboxStacked)
        .padding(.vertical)
        .styleAsListRow(includeDivider: true)
    }
    
    @ViewBuilder
    private func buildAssets(displayable: AssetsDisplayable) -> some View {
        VStack {
            GeometryReader { proxy in
                ScrollView(showsIndicators: false) {
                    let smallItemWidth = (proxy.size.width-Constants.itemsSpacing*2)/2
                    let smallAssetSize = CGSize(width: smallItemWidth, height: 130)
                    self.buildSmallAssetsSection(smallAssets: displayable.assets,
                                                 smallAssetSize: smallAssetSize)
                }
            }
        }
    }
    
    @ViewBuilder
    private func buildSmallAssetsSection(smallAssets: [AssetsItem], smallAssetSize: CGSize) -> some View {
        let columns: [GridItem] = Array(repeating: .init(.flexible()), count: 2)
        LazyVGrid(columns: columns, spacing: Constants.itemsSpacing) {
            ForEach(smallAssets) { item in
                self.buildAsset(item: item, width: smallAssetSize.width, height: smallAssetSize.height)
            }
        }
    }

    private func buildAsset(item: AssetsItem, width: Double, height: Double) -> some View {
        AssetView(item: item,
                  isSelected: self.viewModel.isItemSelected(item),
                  contentMode: .fill,
                  onTap: { self.viewModel.didSelect(item: item) },
                  checkBoxIdentifier: Constants.checkBoxIdentifier)
        .frame(width: width, height: height)
//        .asImageBackground()
        .clipped()
    }
}

extension View {
    func asImageBackground(variant: String? = nil) -> some View {
        self.style(StylistIdentifier(StylistIdentifier.buildFullIdentifier(for: "image", variant: variant).appending("/background")))
            .unredacted()
    }
}

import Biodag
import Combine

// swiftlint:disable redundant_discardable_let
struct OutreachAssetSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        let _ = Features.manager.addFeatureFlag(Flag(name: .realtimeLocalizations, isEnabled: false))
        let viewModel = OutreachAssetSelectionViewModel(onDone: { _ in })
        OutreachAssetSelectionView(viewModel: viewModel)
            .environmentObject(Stylist.create())
            .injectForPreview(adapter: MockAdapter(), type: AssetSelectionAdapter.self)
            .onAppear {
                viewModel.fetchAssets()
            }
    }
    
    struct MockAdapter: AssetSelectionAdapter {
        func getAssetLibrary() -> AnyPublisher<Result<AssetsDisplayable, MaisonKit.ErrorDisplayable>, Error> {
            let urls = MockData.getMockImages()
            return Just(
                .success(
                    AssetsDisplayable(
                        assets: urls.map {
                            .init(id: $0.absoluteString,
                                  asset: .image(source: .url($0)))
                        },
                        selectedAssetsIds: [])
                )
            )
            .setFailureType(to: Error.self)
            .delay(for: .seconds(3), scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
        }
    }
}
// swiftlint:enable redundant_discardable_let
final class MockData {
    static func getMockImages() -> [URL] {
        return [
            "https://i.postimg.cc/gjR5gS5B/Rectangle-14.png",
            "https://i.postimg.cc/hjXNdP0n/Rectangle-15.png",
            "https://i.postimg.cc/Sxq0v4mL/Rectangle-16.png",
            "https://i.postimg.cc/nLcyn1jC/Rectangle-17.png",
            "https://i.postimg.cc/YSnJ0mY8/Rectangle-18.png",
            "https://i.postimg.cc/w38239ww/Rectangle-19.png",
            "https://i.postimg.cc/50DTqdPC/Rectangle-20.png",
            "https://i.postimg.cc/sgcFFL2k/Rectangle-21.png",
            "https://i.postimg.cc/vH5FhTwH/Rectangle-22.png",
            "https://i.postimg.cc/ryB25WbP/Rectangle-23.png",
            "https://i.postimg.cc/59YMHpPz/Rectangle-24.png",
            "https://i.postimg.cc/hv7MSX1J/Rectangle-25.png"
        ]
            .map { URL(string: $0)! }
    }
    
    static func getMockAssets() -> [URL] {
        return [
            "https://i.postimg.cc/Pr2DJm2B/Rectangle-14.png",
            "https://i.postimg.cc/XvTd34Qq/Rectangle-15.png",
            "https://i.postimg.cc/SRGMW8qY/Rectangle-16.png",
            "https://i.postimg.cc/6QG4MFtX/Rectangle-17.png",
            "https://i.postimg.cc/Hsp5TS4w/Rectangle-18.png",
            "https://i.postimg.cc/nhhvGdXF/Rectangle-19.png",
            "https://i.postimg.cc/d1rdVpxB/Rectangle-20.png",
            "https://i.postimg.cc/K8ptqnTn/Rectangle-21.png",
            "https://i.postimg.cc/Vvwtr4yc/Rectangle-22.png",
            "https://i.postimg.cc/y6hc4q96/Rectangle-23.png",
            "https://i.postimg.cc/HLJXfV0F/Rectangle-24.png",
            "https://i.postimg.cc/ZKZPCYZy/Rectangle-25.png"

        ]
            .map { URL(string: $0)! }
    }
}

extension AssetsDisplayable: EmptyStateRepresentable {
    var isEmpty: Bool { self.assets.isEmpty }
    static let loadingDisplayable: Self = AssetsDisplayable(
        assets: MockData.getMockImages().map {
            AssetsItem(id: UUID().uuidString, asset: .image(source: .url($0)))
        },
        selectedAssetsIds: []
    )
}
