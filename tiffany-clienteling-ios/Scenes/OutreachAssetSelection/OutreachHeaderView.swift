//
//  OutreachHeaderView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 24/05/2023.
//

import SwiftUI
import StylableSwiftUI

struct OutreachHeaderView: View {
    
    private let viewModel: OutreachHeaderViewModel
    
    init(viewModel: OutreachHeaderViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        StylableGroup("heading") {
            VStack {
                Text(self.viewModel.title)
                    .style("title")
                Text(self.viewModel.subtitle)
                    .style("subtitle")
            }
            .padding()
        }
    }
}

struct OutreachHeaderView_Previews: PreviewProvider {
    static var previews: some View {
        let viewModel = OutreachAssetSelectionViewModel(onDone: {_ in}).headerViewModel
        OutreachHeaderView(viewModel: viewModel)
            .environmentObject(Stylist.create())
    }
}
