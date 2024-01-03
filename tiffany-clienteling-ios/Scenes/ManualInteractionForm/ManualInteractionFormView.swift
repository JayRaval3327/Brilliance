// 
//  ManualInteractionFormView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 02/01/2024.
//

import SwiftUI

struct ManualInteractionFormView: View {

    @ObservedObject private var viewModel: ManualInteractionFormViewModel

    init(viewModel: ManualInteractionFormViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Text("ManualInteractionFormView")
    }
}