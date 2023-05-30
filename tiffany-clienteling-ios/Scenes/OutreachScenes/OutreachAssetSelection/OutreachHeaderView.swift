//
//  OutreachHeaderView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 24/05/2023.
//

import SwiftUI
import StylableSwiftUI

struct OutreachHeaderView: View {
    
    let title: String
    let subtitle: String
    
    init(title: String, subtitle: String) {
        self.title = title
        self.subtitle = subtitle
    }
    
    var body: some View {
        StylableGroup("heading") {
            VStack {
                Text(self.title)
                    .style("title")
                Text(self.subtitle)
                    .style("subtitle")
            }
            .padding()
        }
    }
}

struct OutreachHeaderView_Previews: PreviewProvider {
    static var previews: some View {
        OutreachHeaderView(title: "Hello", subtitle: "World")
            .frame(maxHeight: .infinity, alignment: .top)
            .environmentObject(Stylist.create())
    }
}
