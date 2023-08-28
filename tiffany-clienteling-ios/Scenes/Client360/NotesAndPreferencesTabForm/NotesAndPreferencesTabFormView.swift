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
            .withFloatingActionView(fabContent: {
                if self.viewModel.showDelete {
                    self.buildDeleteButton()
                        .keyboardAdaptive()
                }
            })
            .alert(alertContext: self.$viewModel.alertContext)
            .style("background")
            .edgesIgnoringSafeArea(.bottom)
            .resignKeyboardOnTapGesture()
    }
    
    @ViewBuilder
    private func buildDeleteButton() -> some View {
        AlertButton(buttonData: ButtonData(label: Labels.alertDeleteButtonTitle,
                                           action: self.viewModel.didTapDelete))
        .padding(.horizontal)
        .padding(.vertical, 20)
    }
}

#if DEBUG
struct NotesAndPreferencesTabFormView_Preview: PreviewProvider {
    static var previews: some View {
        NotesAndPreferencesTabFormView(viewModel: .init(router: PreviewRouter(),
                                                        clientID: "", recordTypeID: ""))
            .environmentObject(Stylist.create())
    }
    
    struct PreviewRouter: GenericFormRouter {
        func presentActionScene(factory: @escaping (MaisonKit.ActionTypeHandler) -> MaisonKit.RouteDescriptor, preferredPresentationStyle: MaisonKit.PresentationStyle?) {
        }
        
        func presentActionScene(factory: @escaping (MaisonKit.ActionTypeHandler) -> MaisonKit.AnyScene, preferredPresentationStyle: MaisonKit.PresentationStyle?) {
        }
    }
}
#endif
