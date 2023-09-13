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
    
    private enum Labels {
        static let alertDeleteButtonTitle = MKLocalizedString("preference.edit.button.delete", comment: "Title of the delete list button")
    }
    
    init(viewModel: NotesAndPreferencesTabFormViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericForm.FormView(viewModel: self.viewModel)
            .alert(alertContext: self.$viewModel.alertContext)
            .withFloatingActionView(fabContent: self.buildDeleteButton)
    }
    
    @ViewBuilder
    private func buildDeleteButton() -> some View {
        if self.viewModel.showDelete {
            Button(title: Labels.alertDeleteButtonTitle,
                   action: self.viewModel.didTapDelete)
            .buttonStyle(.alert)
            .padding(.horizontal)
            .padding(.vertical, 5)
        }
    }
}

#if DEBUG
struct NotesAndPreferencesTabFormView_Preview: PreviewProvider {
    static var previews: some View {
        let vm = NotesAndPreferencesTabFormViewModel(router: PreviewRouter(),
                                                     clientID: "", recordTypeID: "")
        NotesAndPreferencesTabFormView(viewModel: vm)
            .environmentObject(Stylist.create())
            .onAppear { vm.fetchItems() }
    }
    
    struct PreviewRouter: GenericFormRouter {
        func presentActionScene(factory: @escaping (MaisonKit.ActionTypeHandler) -> MaisonKit.RouteDescriptor, preferredPresentationStyle: MaisonKit.PresentationStyle?) {
        }
        
        func presentActionScene(factory: @escaping (MaisonKit.ActionTypeHandler) -> MaisonKit.AnyScene, preferredPresentationStyle: MaisonKit.PresentationStyle?) {
        }
    }
}
#endif
