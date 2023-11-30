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
    private let didTapClientButton: () -> Void
    
    init(clientOpportunity: OpportunityDisplayable, didTapClientButton: @escaping () -> Void) {
        self.clientOpportunity = clientOpportunity
        self.didTapClientButton = didTapClientButton
    }
    
    private enum Constants {
        static let iconWidth: CGFloat = 20
        static let iconHeight: CGFloat = 20
        static let padding: CGFloat = 5
    }
    
    private enum Labels {
        static let clientNameLabel = MKLocalizedString("opportunity.client.label",
                                                       comment: "The label for the client name in the opportunity item")
    }
    
    var body: some View {
        self.buildOpportunityView()
            .padding([.bottom, .vertical], Constants.padding)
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
            self.buildClientNameView()
            HStack(spacing: 5) {
                MaisonKitImage(source: .styledImage(identifier: "icon-opportunity-product"))
                    .frame(width: Constants.iconWidth, height: Constants.iconHeight)
                Text(verbatim: self.clientOpportunity.amount)
                    .style("title")
                Spacer()
            }
        }
    }

    @ViewBuilder
    private func buildClientNameView() -> some View {
        if let client = clientOpportunity.client {
            Button {
                self.didTapClientButton()
            } label: {
                LabeledValueView(values: [LabeledValue(label: Labels.clientNameLabel, value: client.name)])
                    .style("info-label")
            }
        }
    }
}

struct OpportunityItemView_Preview: PreviewProvider {
    static var previews: some View {
        OpportunityItemView(clientOpportunity: .init(id: "123",
                                                    amount: "123",
                                                     name: "Opportunity")) { }
            .environmentObject(Stylist.create())
    }
}
