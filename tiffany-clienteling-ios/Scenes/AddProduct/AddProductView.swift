// 
//  AddProductView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//

import SwiftUI

struct AddProductView: View {

    @ObservedObject private var viewModel: AddProductViewModel

    init(viewModel: AddProductViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Text("AddProductView")
    }
}