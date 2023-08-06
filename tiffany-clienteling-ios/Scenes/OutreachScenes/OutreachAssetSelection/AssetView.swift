//
//  AssetView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/05/2023.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI

struct AssetView: View {
    
    let item: ChooseAssetsItem
    let isSelected: Bool
    let contentMode: ContentMode
    let onTap: () -> Void
    let checkBoxIdentifier: String
    
    private var checkboxIdentifier: StylistIdentifier {
        let identifierString = self.isSelected ? ("\(self.checkBoxIdentifier)-selected") : self.checkBoxIdentifier
        return StylistIdentifier(identifierString)
    }
    
    private var backgroundMedia: some View {
        MediaTypeView(source: self.item.asset)
            .aspectRatio(contentMode: self.contentMode)
    }
    
    private var mainBody: some View {
        VStack {
            HStack {
                Spacer()
                MaisonKitImage(source: .styledImage(identifier: self.checkboxIdentifier))
                    .frame(width: 20, height: 20)
                    .padding(10)
            }
            Spacer()
        }.contentShape(Rectangle())
    }
    
    var body: some View {
        Button(action: self.onTap) {
            self.mainBody
        }
        .buttonStyle(.plain)
        .background(self.backgroundMedia)
    }
}
