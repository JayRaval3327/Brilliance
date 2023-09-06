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
        static let scanButtonTitle = MKLocalizedString("add-product.scan.product.title", comment: "The title for the scan button")
        static let skuTextTitle = MKLocalizedString("add-product.scan.product.sku.title", comment: "The title for the text that displays the sku")
    }
    
    @ObservedObject private var viewModel: AddProductViewModel
    
    init(viewModel: AddProductViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        VStack(spacing: 5) {
            Text(Labels.skuTextTitle)
                .style("body")
                .frame(minWidth: 0, maxWidth: .infinity, maxHeight: 40, alignment: .leading)
                .padding()
            buildScanProductButton()
            Spacer()
        }
    }
    
    @ViewBuilder
    private func buildScanProductButton() -> some View {
        Button(action: self.viewModel.didTapScanProduct) {
            StylableGroup("button-tertiary") {
                HStack {
                    Text(verbatim: Labels.scanButtonTitle)
                        .foregroundColor(.black)
                    MaisonKitImage(source: .styledImage(identifier: "icon-scan-qr"))
                        .frame(width: 20, height: 20)
                }
            }.contentShape(Rectangle())
                .buttonStyle(.plain)
                .padding()
                .frame(minWidth: 0, maxWidth: .infinity, alignment: .center)
                .overlay(
                    Rectangle()
                        .stroke(.black, lineWidth: 0.5)
                )
                .styleInputContent()
        }
    }
}
