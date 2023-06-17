//
//  OpportunityItemView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-14.
//

import SwiftUI
import StylableSwiftUI
import MaisonKit
import MaisonKitUI
import StylableSwiftUI

struct OpportunityItemView: View {
    
    var title: String
    var subTitle: String
    var amount : String
    var tag : TagFactory
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5.0){
            HStack(spacing: 5.0){
                Text(verbatim: self.title)
                    .font(.system(size: 14))
                    .foregroundColor(.black)
//                    .style("title")
                
//                Tag(title: "200K")
//                    .tagStyle(.primary)
//                Tag(title: "primaryPrice", padded: true, variant: .alert)
//                    .tagStyle(.primary)
//                tag.makeView
                
                
                Spacer()
                MaisonKitImage(source: .styledImage(identifier: "icon-right"))
                    .frame(width: 20, height: 20)
            }
            Text(verbatim: self.subTitle)
                .multilineTextAlignment(.leading)
                .style("body")
                .minimumScaleFactor(0.8)
            
            HStack(spacing: 5.0){
                MaisonKitImage(source: .styledImage(identifier: "icon-cart"))
                    .frame(width: 20, height: 20)
                Text(verbatim: "$ \(amount)")
                    .font(.system(size: 14))
                    .foregroundColor(.black)
                Spacer()
            }
        }
        .padding([.bottom])
    }
    
}
