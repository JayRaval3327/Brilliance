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
                   expandHorizontally: true,
                   action: self.viewModel.didTapDelete)
            .buttonStyle(.alert)
            .padding(.horizontal)
            .padding(.vertical, 5)
        }
    }
}

#if DEBUG
import Combine
import Biodag
struct NotesAndPreferencesTabFormView_Preview: PreviewProvider {
    static var previews: some View {
        let vm = NotesAndPreferencesTabFormViewModel(router: PreviewRouter(),
                                                     clientID: "",
                                                     recordTypeID: "",
                                                     preferenceID: "")
        NotesAndPreferencesTabFormView(viewModel: vm)
            .environmentObject(Stylist.create())
            .onAppear {
                vm.fetchItems()
            }
            .injectForPreview(adapter: PreviewAdapter(),
                              type: Client360DetailsAdapter.self)
    }
    
    struct PreviewRouter: GenericFormRouter {
        func presentActionScene(factory: @escaping (MaisonKit.ActionTypeHandler) -> MaisonKit.RouteDescriptor, preferredPresentationStyle: MaisonKit.PresentationStyle?) {
        }
        
        func presentActionScene(factory: @escaping (MaisonKit.ActionTypeHandler) -> MaisonKit.AnyScene, preferredPresentationStyle: MaisonKit.PresentationStyle?) {
        }
    }
    
    struct PreviewAdapter: Client360DetailsAdapter {
        func fetchNotesAndPreferences(clientID: String) -> AnyPublisher<Result<NotesAndPreferencesDisplayable, ErrorDisplayable>, Error> {
            fatalError()
        }
        
        func fetchDynamicForm(recordTypeID: String, preferenceID: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
            return Just(
                .success(
                    .init(structure: .init(pages: [],
                                           rules: [:]))
                )
            )
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
        }
        
        func upsertPrefernce(preferenceID: String?, recordTypeID: String, clientID: String, data: AnyFormData) -> Future<Void, ErrorDisplayable> {
            fatalError()
        }
        
        func deletePreference(preferenceID: String, clientID: String) -> Future<Void, ErrorDisplayable> {
            fatalError()
        }
    }
}
#endif
