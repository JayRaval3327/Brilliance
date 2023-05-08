// 
//  JewelryBoxView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//

import SwiftUI
import MaisonKit
struct JewelryBoxView: View {

    @ObservedObject private var viewModel: JewelryBoxViewModel

    init(viewModel: JewelryBoxViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Text("JewelryBoxView")
    }
}
