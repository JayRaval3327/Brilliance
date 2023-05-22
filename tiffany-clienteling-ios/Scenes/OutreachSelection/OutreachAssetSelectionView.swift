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

    var body: some View {
        VStack {
            FormTypeToggle(value: self.$viewModel.assetsToggledOff,
                           icon: nil,
                           title: "No Asset",
                           badge: nil,
                           subtitle: "Send your message without any imagery attached",
                           trailingIcon: nil)
            .formTypeToggleStyle(.checkboxStacked)
            .padding(.vertical)
            .styleAsListRow(includeDivider: true)
            ScrollView(showsIndicators: false) {
                FormTypeGroupGrid(numberOfColumns: 2) {
                    ResultStateViewBuilder(result: self.viewModel.images)
                        .buildContent { images in
                            self.buildAssetsView(assets: images)
                        }
                }
            }
            .onAppear {
                viewModel.fetchImages()
            }
        }
        .padding()
    }
    
    private func buildAssetsView(assets: [ImageSource]) -> some View {
        ForEach(Array(0..<assets.count), id: \.self) { index in
            let image = assets[index]
            AssetView(item: image,
                      isSelected: self.viewModel.selectedAssets.contains(image.url!),
                      contentMode: .fill,
                      onTap: { self.viewModel.didSelect(source: image) })
            .padding()
        }
    }
}

extension ImageSource {
    var url: URL? {
        switch self {
        case .url(let url):
            return url
        default:
            return nil
        }
    }
}

struct OutreachAssetSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        OutreachAssetSelectionView(viewModel: OutreachAssetSelectionViewModel(onDone: { _ in
            
        }))
        .environmentObject(Stylist.create())
    }
}
