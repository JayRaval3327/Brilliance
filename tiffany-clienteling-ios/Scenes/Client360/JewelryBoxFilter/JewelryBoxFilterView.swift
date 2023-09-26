// 
//  JewelryBoxFilterView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-22.
//

import SwiftUI
import MaisonKit

struct JewelryBoxFilterView: View {

    @ObservedObject private var viewModel: JewelryBoxFilterViewModel

    init(viewModel: JewelryBoxFilterViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericForm.FormView(viewModel: viewModel)
    }
}
