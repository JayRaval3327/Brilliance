//
//  OpportunityCard.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 12/12/2023.
//

import SwiftUI
import StylableSwiftUI
import MaisonKitUI
import MaisonKit

struct OpportunityCard: View {
    let opportunity: OpportunityDisplayable
    let onActionTapped: (ActionType) -> Void
    
    private enum Constants {
        static let indicatorSize: CGFloat = 7
        static let smallIndicatorSize: CGFloat = 4
        static let assetsBlockSize: CGFloat = 30
    }
    
    private enum Labels {
        static let numberOfProductsFormat = MKLocalizedStringEnglishFallBack("opportunity.item.products.count",
                                                                             comment: "the number of products text")
    }
    
    var body: some View {
        StylableGroup("opportunity-card") {
            VStack(alignment: .leading) {
                self.buildOpportunityInfo()
                self.buildAssetAndPriceView()
            }
            .style("background")
            .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 4)
            .contextMenu(actions: self.opportunity.quickActions, performActionType: self.onActionTapped)
        }
        .padding(.vertical, 9)
        .padding(.horizontal, 15)
    }
    
    @ViewBuilder
    private func buildOpportunityInfo() -> some View {
        VStack(alignment: .leading) {
            Text.title(verbatim: self.opportunity.name)
                .stackWithAccessory(if: true)
            HStack {
                self.createTagView()
                self.createDateView()
            }
            self.buildClientNameView()
        }
        .padding(.top, 10)
        .padding(.horizontal, 12)
    }
    
    @ViewBuilder
    private func createTagView() -> some View {
        if let tag = self.opportunity.tag {
            Tag(title: tag)
                .tagStyle(.secondary)
        }
    }
    
    @ViewBuilder
    private func createDateView() -> some View {
        if let closeDate = self.opportunity.closeDate {
            Info(icon: .styledImage(identifier: "icon-expired"),
                 value: closeDate.formatted(date: .numeric, time: .omitted))
            
        }
    }
    
    @ViewBuilder
    private func buildClientNameView() -> some View {
        HStack {
            buildClientContactableIndicator()
            Text.subtitle(verbatim: self.opportunity.client?.name ?? Localization.Strings.notAvailable)
            Indicator(contentType: .color(.black),
                      size: Constants.smallIndicatorSize)
            Text.subtitle(verbatim: self.opportunity.type ?? Localization.Strings.notAvailable)
        }
    }
    
    @ViewBuilder
    private func buildClientContactableIndicator() -> some View {
        StylableGroup(self.contactableIdentifier) {
                Rectangle()
                    .fill(.clear)
                    .frame(width: Constants.indicatorSize, height: Constants.indicatorSize)
                    .style("background")
            }
    }
    
    private var contactableIdentifier: String {
        StylistIdentifier.buildFullIdentifier(
            for: "contactable",
            variant: opportunity.client?.isContactable == true ? nil : "disabled")
    }

    @ViewBuilder
    private func buildAssetAndPriceView() -> some View {
        StylableGroup("tray") {
            HStack {
                let assets: [MediaType] = self.opportunity.assets.map { .image(source: $0) }
                HStack {
                    AssetsGroupView(assets: assets, blockSize: Constants.assetsBlockSize)
                    Text.subtitle(verbatim: String(format: Labels.numberOfProductsFormat, assets.count))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Text.subtitle(self.opportunity.amount)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 7)
        }
        .style("overlay")
    }
}

struct OpportunityCard_Previews: PreviewProvider {
    static var previews: some View {
        let opportunity = OpportunityDisplayable(
            id: "",
            tag: "Intent to purchase",
            amount: "100.00$",
            name: "Birthday Gifts",
            client: .init(id: "Jane Adams", isContactable: false, name: "Jane Adams"),
            type: "High Jewelry",
            quickActions: [.outreachMenuAction(clientId: "")],
            assets: [
                URL(string: "https://picsum.photos/200/300")!,
                URL(string: "https://picsum.photos/200/300")!, 
                URL(string: "https://picsum.photos/200/300")!
            ].map { .url($0) },
            closeDate: .now
        )
        OpportunityCard(opportunity: opportunity,
                        onActionTapped: { _ in })
            .environmentObject(Stylist.create())
    }
}
