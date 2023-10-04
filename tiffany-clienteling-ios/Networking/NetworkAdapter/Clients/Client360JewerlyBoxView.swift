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
    
    private let items: [Client360Displayable.JewelryBoxItem]
    private let performAction: () -> Void

    private enum Labels {
        static let title = MKLocalizedString("jewelry-box.title", comment: "The title of the jewelry box screen")
    }
    
    init(items: [Client360Displayable.JewelryBoxItem],
         performAction: @escaping () -> Void = {}) {
        self.items = items
        self.performAction = performAction
    }
    
    var body: some View {
        VStack {
            SectionHeaderView(title: Labels.title) {
                AccessoryViewFactory.disclosureIndicator(isHidden: false)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .onTapGesture(perform: performAction)
            .padding(.horizontal)
            FormTypeGroupCarousel(scrollInset: 0) {
                ForEach(self.items) { item in
                    self.buildItemView(item)
                }
                .frame(height: 148, alignment: .top)
            }
        }
        .padding(.horizontal, 0)
    }
    
    @ViewBuilder
    private func buildItemView(_ item: Client360Displayable.JewelryBoxItem) -> some View {
        StylableGroup("jewelry-box-tile") {
            VStack {
                MaisonKitImage(source: item.icon)
                    .padding(16)
                    .asImageBackground()
                    .clipShape(Circle())
                    .frame(width: 80, height: 80)
                Text.title(item.title)
                Text.subtitle(item.subtitle)
            }
            .style("background")
        }
        .padding(.horizontal, 10)
    }
}

struct Client360JewerlyBoxView_Preview: PreviewProvider {
    static var previews: some View {
//        let icon = ImageSource.url(URL(string: "https://media.tiffany.com/is/image/tiffanydm/Watches")!)
        let icon: ImageSource = .styledImage(identifier: "Watches")
        Client360JewerlyBoxView(
            items: [
                .init(title: "Example",
                      subtitle: "Example",
                      icon: icon),
                .init(title: "Example",
                      subtitle: "Example",
                      icon: icon),
                .init(title: "",
                      subtitle: "Example",
                      icon: icon)
            ]
        )
        .environmentObject(Stylist.create())
        .frame(height: 250)
    }
}
