//
//  Client360JewerlyBoxView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 25/06/2023.
//

import SwiftUI
import MaisonKitUI
import StylableSwiftUI
import MaisonKit

struct Client360JewerlyBoxView: View {
    
    let performAction: () -> Void
    
    enum Labels {
        static let title = MKLocalizedString("jewelry-box.title", comment: "The title of the jewelry box screen")
    }
    
    var body: some View {
        VStack {
            SectionHeaderView(title: Labels.title) {
                AccessoryViewFactory.disclosureIndicator(isHidden: false)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .onTapGesture(perform: performAction)
            }
            FormTypeGroupCarousel(scrollInset: 0) {
                StylableGroup("jewelry-box-tile") {
                    VStack {
                        StylableGroup("image") {
                            VStack {
                                MaisonKitImage(source: .styledImage(identifier: "icon-jewelry-box"))
                                    .frame(width: 60, height: 60)
                            }
                            .frame(width: 80, height: 80)
                            .style("background")
                            .clipShape(Circle())
                        }
                        Text("$17,200")
                            .style("title")
                        Text("4 items")
                            .style("subtitle")
                    }
                    .style("background")
                }
            }
            .frame(height: 148)
        }
        .padding()
    }
}


struct Client360JewerlyBoxView_Preview: PreviewProvider {
    static var previews: some View {
        Client360JewerlyBoxView(performAction: {})
            .environmentObject(Stylist.create())
    }
}


