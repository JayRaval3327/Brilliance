// 
//  AddProductView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//

import SwiftUI
import StylableSwiftUI
import MaisonKit

struct AddProductView: View {
    
    private enum Labels {
        static let title = MKLocalizedString("new-opportunity.title", comment: "")
        static let saveTitle = MKLocalizedString("new-opportunity.navigationBar.trailing.save.title", comment: "")
        static let cancelTitle = MKLocalizedString("new-opportunity.navigationBar.leading.title", comment: "")
        static let nextTitle = MKLocalizedString("new-opportunity.navigationBar.trailing.next.title", comment: "")
        static let scanButtonTitle = MKLocalizedString("add-product.scan.product.title", comment: "")
    }
    
    @ObservedObject private var viewModel: AddProductViewModel

    init(viewModel: AddProductViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack{
            buildScanProductButton()
            Spacer()
        }
        
    }
    
    @ViewBuilder
    private func buildScanProductButton() -> some View {
        Button(action: self.viewModel.didTapScanProduct) {
            HStack {
                Text(verbatim: Labels.scanButtonTitle)
                MaisonKitImage(source: .styledImage(identifier: "icon-right"))
                    .frame(width: 20, height: 20)
            }.contentShape(Rectangle()) // To stack the whole row to be tapped
                .padding()
                .frame(minWidth: 0, maxWidth: .infinity, alignment: .center)
                .overlay(
                    Rectangle()
                        .stroke(.black, lineWidth: 0.5)
                )
            .styleInputContent()
        }
        .buttonStyle(.plain)// To enable tapping when in a list
    }
}
