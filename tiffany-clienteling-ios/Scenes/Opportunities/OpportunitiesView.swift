// 
//  OpportunitiesView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import SwiftUI

struct OpportunitiesView: View {

    @ObservedObject private var viewModel: OpportunitiesViewModel

    init(viewModel: OpportunitiesViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Text("OpportunitiesView")
    }
}