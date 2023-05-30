// 
//  NotesAndPreferencesView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

struct NotesAndPreferencesView: View {

    @ObservedObject private var viewModel: NotesAndPreferencesViewModel

    init(viewModel: NotesAndPreferencesViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Text("NotesAndPreferencesView")
    }
}


//struct NotesAndPreferencesView_Preview: PreviewProvider {
//    static var previews: some View {
//
//    }
//}
