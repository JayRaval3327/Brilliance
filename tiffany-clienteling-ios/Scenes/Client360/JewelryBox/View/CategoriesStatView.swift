//
//  CategoriesStatView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 10/05/2023.
//

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

/// A view to show an array of categories
struct CategoriesStatView: View {
    let items: [CategoryDetailStatView.Data]
    var body: some View {
        HStack(alignment: .top, spacing: 25) {
            VStack {
                ForEach(0..<items.count, id: \.self) { index in
                    CategoryDetailStatView(data: self.items[index])
                }
            }
        }
    }
}

struct CategoryDetailStatView: View {

    enum Style {
        case leading
        case trailing
    }
    
    struct Data {
        let color: Color
        let title: String
        let subtitle: String
        let style: Style
        
        init(color: Color, title: String, subtitle: String, style: Style) {
            self.color = color
            self.title = title
            self.subtitle = subtitle
            self.style = style
        }
    }

    let data: Data
    var body: some View {
        StylableGroup("stat-item") {
            switch data.style {
            case .leading:
                HStack(spacing: 5) {
                    Circle().frame(width: 7, height: 7)
                        .foregroundColor(self.data.color)
                    Text(self.data.subtitle)
                        .style("subtitle")
                        .bold()
                    Text(self.data.title)
                        .style("title")
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            case .trailing:
                HStack(alignment: .bottom) {
                    HStack(spacing: 5) {
                        Circle().frame(width: 7, height: 7)
                            .foregroundColor(self.data.color)
                        Text(self.data.title)
                            .style("title")
                    }
                    Spacer()
                    Text(self.data.subtitle)
                        .style("subtitle")
                }
            }
         
        }
    }
}

struct CategoriesStatView_Previews: PreviewProvider {
    static var previews: some View {
        CategoriesStatView(items: [.init(color: .red, title: "Title", subtitle: "Subtitle", style: .leading)])
            .environmentObject(Stylist.create())
    }
}
