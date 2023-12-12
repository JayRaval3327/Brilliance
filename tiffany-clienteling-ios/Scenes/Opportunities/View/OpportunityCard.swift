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
    var body: some View {
        StylableGroup("opportunities") {
            VStack(alignment: .leading) {
                Text.title(verbatim: self.opportunity.name)
                    .stackWithAccessory(if: true)
                HStack {
                    self.createTagView()
                    Info(icon: .styledImage(identifier: "icon-expired"), value: "01/12/2023")
                }
                self.buildClientNameView()
                HStack {
                    AssetsGroupView(assets: opportunity.images.map { .image(source: .url($0)) }, blockSize: 25)
                    Text.body(verbatim: "\(opportunity.images.count) products")
                }
            }
            .padding()
            .style("background")
        }
    }
    @ViewBuilder
    private func createTagView() -> some View {
        if let tag = self.opportunity.tag {
            let view = tag.makeView()
            AnyView(erasing: view)
        }
    }
    @ViewBuilder
    private func buildClientNameView() -> some View {
        HStack {
            Indicator(contentType: .color(.init(hex: "#6A9A0B")), size: 7)
            Text.body(verbatim: self.opportunity.clientName ?? "")
            Indicator(contentType: .color(.black),
                      size: 4)
                .padding(.top, 3)
            Text.body(verbatim: self.opportunity.type ?? "")
        }
    }
}

struct OpportunityCard_Previews: PreviewProvider {
    static var previews: some View {
        let opportunity = OpportunityDisplayable(
            id: "",
            tag: TagFactory(title: "Intent to purchase"),
            amount: "100.00$",
            name: "Birthday Gifts",
            clientName: "Jane Adams",
            type: "High Jewelry",
            images: [
                URL(string: "https://picsum.photos/200/300")!,
                URL(string: "https://picsum.photos/200/300")!, 
                URL(string: "https://picsum.photos/200/300")!
            ]
        )
        OpportunityCard(opportunity: opportunity)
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
