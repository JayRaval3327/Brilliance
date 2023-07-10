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
            .buildContent(self.buildAssets)
            .padding()
    }
    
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
    private func buildAssets(displayable: ChooseAssetsDisplayable) -> some View {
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
    private func buildSmallAssetsSection(smallAssets: [ChooseAssetsItem], smallAssetSize: CGSize) -> some View {
        let columns: [GridItem] = Array(repeating: .init(.flexible()), count: 2)
        LazyVGrid(columns: columns, spacing: Constants.itemsSpacing) {
            ForEach(smallAssets) { item in
                self.buildAsset(item: item, width: smallAssetSize.width, height: smallAssetSize.height)
            }
        }
    }

    private func buildAsset(item: ChooseAssetsItem, width: Double, height: Double) -> some View {
        AssetView(item: item,
                  isSelected: self.viewModel.isItemSelected(item),
                  contentMode: .fit,
                  onTap: { self.viewModel.didSelect(item: item) },
                  checkBoxIdentifier: Constants.checkBoxIdentifier)
        .frame(width: width, height: height)
        .asImageBackground()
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
//            .inject {
//                Module { MockAdapter() as CustomOutreachAdapter }
//            }
            .onAppear {
                viewModel.fetchAssets()
            }
    }
    
    struct MockAdapter: CustomOutreachAdapter {
        func getAssetLibrary() -> AnyPublisher<Result<MaisonKit.ChooseAssetsDisplayable, MaisonKit.ErrorDisplayable>, Error> {
            let urls = MockData.getMockImages()
            return Just(
                .success(
                    ChooseAssetsDisplayable(
                        assets: urls.map {
                            .init(id: $0.absoluteString,
                                  asset: .image(source: .url($0)))
                        },
                        selectedAssetsIds: [])
                )
            )
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
        }
    }
}
