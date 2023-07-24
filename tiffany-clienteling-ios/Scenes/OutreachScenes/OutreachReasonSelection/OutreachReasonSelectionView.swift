// 
//  OutreachReasonSelectionView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-23.
//

import SwiftUI
import MaisonKit

struct OutreachReasonSelectionView: View {

    @ObservedObject private var viewModel: OutreachReasonSelectionViewModel

    init(viewModel: OutreachReasonSelectionViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        SelectionListView(items: self.viewModel.reasons,
                          selection: self.$viewModel.selectedReasonId,
                          rowStylistIdentifier: "input") { reason in
            ListItemView(title: reason.name)
            // The selection list is in edit mode, but the contents of the list item view are not
                .environment(\.editMode, .constant(.inactive))
        }.environment(\.editMode, .constant(.active))
            .edgesIgnoringSafeArea(.bottom)
    }
}
