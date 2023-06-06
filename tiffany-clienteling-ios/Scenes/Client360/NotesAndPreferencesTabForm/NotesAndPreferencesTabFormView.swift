// 
//  NotesAndPreferencesTabFormView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import SwiftUI
import MaisonKitUI
import MaisonKit
import StylableSwiftUI

struct NotesAndPreferencesTabFormView: View {

    @ObservedObject private var viewModel: NotesAndPreferencesTabFormViewModel

    init(viewModel: NotesAndPreferencesTabFormViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        Text("NotesAndPreferencesTabFormView")
    }
}

struct NotesAndPreferencesTabFormView_Preivew: PreviewProvider {
    static var previews: some View {
        let stylist: Stylist = .create()
        let factory = SceneFactory(stylist: stylist,
                                   styleContainer: .create(with: stylist),
                                   webStylist: .unstyled,
                                   registry: .init())
        let router = DefaultGenericFormRouter(controller: .init(), factory: factory)
        NotesAndPreferencesTabFormView(viewModel: .init(router: router, recordTypeId: ""))
            .environmentObject(stylist)
    }
}
