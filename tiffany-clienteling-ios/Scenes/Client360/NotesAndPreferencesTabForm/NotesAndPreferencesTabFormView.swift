// 
//  NotesAndPreferencesTabFormView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import SwiftUI
import MaisonKitUI
import MaisonKit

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
        let factory = SceneFactory(stylist: .create(),
                                   styleContainer: .create(with: .create()),
                                   webStylist: .unstyled,
                                   registry: .init())
        NotesAndPreferencesTabFormView(viewModel: NotesAndPreferencesTabFormViewModel(
            router: DefaultGenericFormRouter(controller: NotesAndPreferencesViewController(), factory: factory),
            recordTypeId: "")
        )
    }
}
