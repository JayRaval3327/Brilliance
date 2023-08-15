//
//  OpportunityItemView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-14.
//

import SwiftUI
import StylableSwiftUI
import MaisonKit

struct OpportunityItemView: View {
    private let clientOpportunity: OpportunityDisplayable
    
    init(clientOpportunity: OpportunityDisplayable) {
        self.clientOpportunity = clientOpportunity
    }
    
    private enum Constants {
        static let iconWidth: CGFloat = 20
        static let iconHeight: CGFloat = 20
    }
    
    var body: some View {
        self.buildOpportunityView()
            .padding(.vertical, 5)
            .styleAsListRow(includeDivider: true)
    }
    
    private func buildOpportunityView() -> some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(spacing: 5) {
                Text(verbatim: self.clientOpportunity.name)
                    .style("title")
                
                if let tag = clientOpportunity.tag {
                    tag.makeView().eraseToAnyView()
                }
                Spacer()
                MaisonKitImage(source: .styledImage(identifier: "icon-right"))
                    .frame(width: 20, height: 20)
            }
            if let description = clientOpportunity.type {
                Text(description.isEmpty ? "N/A" : description)
                    .multilineTextAlignment(.leading)
                    .style("body")
                    .minimumScaleFactor(0.8)
            }
            if let clientName = clientOpportunity.clientName {
                HStack {
                    MaisonKitImage(source: .styledImage(identifier: "dark_button-tabbar[disabled]_icon-clients"))
                        .frame(width: Constants.iconWidth, height: Constants.iconHeight)
                    Text(clientName)
                        .multilineTextAlignment(.leading)
                        .style("body")
                        .minimumScaleFactor(0.8)
                }
            }
            HStack(spacing: 5) {
                MaisonKitImage(source: .disk(name: "icon-opportunity-product", bundle: .main))
                    .frame(width: Constants.iconWidth, height: Constants.iconHeight)
                Text(verbatim: self.clientOpportunity.amount)
                    .style("title")
                Spacer()
            }
        }
    }
}

struct OpportunityItemView_Preview: PreviewProvider {
    static var previews: some View {
        OpportunityItemView(clientOpportunity: .init(id: "123",
                                                    amount: "123",
                                                    name: "Opportunity",
                                                    clientName: "Yona Harel"))
            .environmentObject(Stylist.create())
    }
}
