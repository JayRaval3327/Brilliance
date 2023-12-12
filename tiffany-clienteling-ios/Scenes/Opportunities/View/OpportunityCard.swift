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
        StylableGroup("opportunity-card") {
            VStack(alignment: .leading) {
                Text.title(verbatim: self.opportunity.name)
                    .stackWithAccessory(if: true)
                self.createTagView()
                HStack {
                    Text.body(verbatim: self.opportunity.clientName ?? "")
                    
                }
            }
          
            .style("background")
            .padding()
            .background {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.clear)
                    .shadow(radius: 10)
            }
        }
    }
    @ViewBuilder
    func createTagView() -> some View {
        if let tag = self.opportunity.tag {
            let view = tag.makeView()
            AnyView(erasing: view)
        }
    }
}

struct OpportunityCard_Previews: PreviewProvider {
    static var previews: some View {
        let opportunity = OpportunityDisplayable(
            id: "",
            tag: TagFactory(title: "High Jewelry"),
            amount: "",
            name: "Birthday Gifts",
            clientName: "Jane Adams"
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
