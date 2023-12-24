//
//  AssetGroup.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 12/12/2023.
//

import SwiftUI
import StylableSwiftUI
import MaisonKit

struct AssetsGroupView: View {

    private enum Labels {
        static let extraAssetsAmountTitle = MKLocalizedString("assets-group.extra-assets-amount.title",
                                                              comment: "The title of extra assets amount in assets group block")
    }

    private enum Constants {
        static let dividerWidth: Double = 3
        static let maxItems: Int = 5
    }

    let assets: [MediaType]
    let blockSize: CGFloat

    init(assets: [MediaType], blockSize: CGFloat = 120) {
        self.assets = Array(assets.prefix(Constants.maxItems))
        self.blockSize = blockSize
    }

    var body: some View {
        StylableGroup("image") {
            self.buildAssetsBlock()
                .frame(height: self.blockSize)
                .style("background")
        }
    }

    @ViewBuilder
    private func buildAssetsBlock() -> some View {
        HStack(spacing: 0) {
            ForEach(Array(self.assets.enumerated()), id: \.offset) { index, asset in
                if index == self.assets.count - 1 {
                    self.build1AssetBlock(asset: asset, width: self.blockSize, height: self.blockSize)
                } else {
                    self.build1AssetBlock(asset: asset, width: (self.blockSize/2), height: self.blockSize)
                    self.buildSpacer()
                }
            }
        }
    }

    private func build1AssetBlock(asset: MediaType, width: CGFloat, height: CGFloat? = nil) -> some View {
        MediaTypeView(source: .init(from: asset))
            .aspectRatio(contentMode: .fill)
            .frame(width: width, height: height)
            .clipped()
    }

    private func build2AssetsBlock(asset1: MediaType, asset2: MediaType) -> some View {
        HStack(spacing: 0) {
            self.build1AssetBlock(asset: asset1, width: (self.blockSize/2) - Constants.dividerWidth/2)
            self.buildSpacer()
            self.build1AssetBlock(asset: asset2, width: (self.blockSize/2) - Constants.dividerWidth/2)
        }
    }

    private func build3AssetsBlock(asset1: MediaType, asset2: MediaType, asset3: MediaType, extraAssetsAmount: Int) -> some View {
        HStack(spacing: 0) {
            self.build1AssetBlock(asset: asset1, width: self.blockSize * 0.4 - Constants.dividerWidth/2)
            self.buildSpacer()
            VStack(spacing: 0) {
                self.build2AssetsBlock(asset1: asset2, asset2: asset3)
            }
        }
    }

    private func buildSpacer(isVertical: Bool = true) -> some View {
        Group {
            if isVertical {
                Rectangle().fill(.white)
                    .frame(width: Constants.dividerWidth)
            } else {
                Rectangle().fill(.white)
                    .frame(height: Constants.dividerWidth)
            }
        }
        .style("line")
    }
}

extension ExtendedMediaType {
    init(from mediaType: MediaType) {
        switch mediaType {
        case .image(let source):
            self = .image(source: source)
        case .video(let source, let preview):
            self = .video(source: source, preview: preview)
        }
    }
}

struct AssetGroupView_Previews: PreviewProvider {
    static var previews: some View {
        let opportunity = OpportunityDisplayable(
            id: "",
            tag: "Intent to purchase",
            amount: "100.00$",
            name: "Birthday Gifts",
            client: .init(id: "Jane Adams", isContactable: true, name: "Jane Adams"),
            type: "High Jewelry",
            quickActions: [.outreachMenuAction(clientId: "")],
            assets: [
                URL(string: "https://picsum.photos/200/300")!,
                URL(string: "https://picsum.photos/200/300")!,
                URL(string: "https://picsum.photos/200/300")!,
                URL(string: "https://picsum.photos/200/300")!,
                URL(string: "https://picsum.photos/200/300")!,
                URL(string: "https://picsum.photos/200/300")!,
                URL(string: "https://picsum.photos/200/300")!

            ].map {.url($0) },
            closeDate: .now
        )
        OpportunityCard(opportunity: opportunity,
                        onActionTapped: { _ in })
            .environmentObject(Stylist.create())
    }
}
