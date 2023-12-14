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
    var body: some View {
        StylableGroup("opportunity-card") {
            VStack(alignment: .leading) {
                Text.title(verbatim: self.opportunity.name)
                    .stackWithAccessory(if: true)
                HStack {
                    self.createTagView()
                    Info(icon: .styledImage(identifier: "icon-expired"), value: "01/12/2023")
                }
                self.buildClientNameView()
                HStack {
                    AssetsGroupView(assets: self.opportunity.assets.map { .image(source: $0) },
                                    blockSize: 25)
                    Text.subtitle(verbatim: "\(opportunity.assets.count) products")
                }
            }
            .padding()
            .style("background")
            .contextMenu(actions: self.opportunity.quickActions, performActionType: self.onActionTapped)
        }
        .padding()
    }
    @ViewBuilder
    private func createTagView() -> some View {
        if let tag = self.opportunity.tag {
            Tag(title: tag)
                .tagStyle(.secondary)
        }
    }
    @ViewBuilder
    private func buildClientNameView() -> some View {
        HStack {
            Indicator(contentType: .color(.init(hex: "#6A9A0B")), size: 7)
            Text.subtitle(verbatim: self.opportunity.client?.name ?? "")
            Indicator(contentType: .color(.black),
                      size: 4)
            Text.subtitle(verbatim: self.opportunity.type ?? "")
        }
    }
}

struct OpportunityCard_Previews: PreviewProvider {
    static var previews: some View {
        let opportunity = OpportunityDisplayable(
            id: "",
            tag: "Intent to purchase",
            amount: "100.00$",
            name: "Birthday Gifts",
            client: .init(id: "Jane Adams", name: "Jane Adams"),
            type: "High Jewelry",
            quickActions: [.outreachMenuAction(clientId: "")],
            assets: [
                URL(string: "https://picsum.photos/200/300")!,
                URL(string: "https://picsum.photos/200/300")!, 
                URL(string: "https://picsum.photos/200/300")!
            ].map {.url($0) }
        )
        OpportunityCard(opportunity: opportunity,
                        onActionTapped: { _ in })
            .environmentObject(Stylist.create())
    }
}

extension Text {
    static func title(verbatim text: String) -> some View {
        return Text(verbatim: text)
            .style("title")
    }
    
    static func subtitle(verbatim text: String) -> some View {
        return Text(verbatim: text)
            .style("subtitle")
    }

    static func body(verbatim text: String) -> some View {
        return Text(verbatim: text)
            .style("body")
    }
}
