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
    }
    
    var body: some View {
        StylableGroup("opportunity-card") {
            VStack(alignment: .leading) {
                Text.title(verbatim: self.opportunity.name)
                    .stackWithAccessory(if: true)
                HStack {
                    self.createTagView()
                    self.createDateView()
                }
                self.buildClientNameView()
                
                self.buildAssetAndPriceView()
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
    private func createDateView() -> some View {
        if let closeDate = self.opportunity.closeDate?.value {
            Info(icon: .styledImage(identifier: "icon-expired"), value: DateFormatter.monthDateAndYearFormatter.string(from: closeDate))
        }
    }
    
    @ViewBuilder
    private func buildClientNameView() -> some View {
        HStack {
            buildClientContactableIndicator()
            Text.subtitle(verbatim: self.opportunity.client?.name ?? "")
            Indicator(contentType: .color(.black),
                      size: Constants.smallIndicatorSize)
            Text.subtitle(verbatim: self.opportunity.type ?? "")
        }
    }
    
    @ViewBuilder
    private func buildClientContactableIndicator() -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(
            for: "contactable",
            variant: opportunity.client?.isContactable == true ? nil : "disabled")) {
                Rectangle()
                    .fill(.clear)
                    .frame(width: Constants.indicatorSize, height: Constants.indicatorSize)
                    .style("background")
            }
    }
    
    @ViewBuilder
    func buildAssetAndPriceView() -> some View {
        HStack {
            AssetsGroupView(assets: self.opportunity.assets.map { .image(source: $0) },
                            blockSize: 25)
            Text.subtitle(verbatim: "\(opportunity.assets.count) products")
            
            Spacer()
            
            Text.subtitle(opportunity.amount)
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
            client: .init(id: "Jane Adams", isContactable: true, name: "Jane Adams"),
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

extension DateFormatter {
    static let monthDateAndYearFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd/YYYY"
        formatter.calendar = Calendar(identifier: .iso8601)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()
}
