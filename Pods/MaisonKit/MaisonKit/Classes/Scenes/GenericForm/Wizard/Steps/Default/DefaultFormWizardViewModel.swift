// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import UIKit
import MaisonKitUI
import SwiftUI
import Combine

final class DefaultFormWizardViewModel: FormWizardStepViewModel<AnyFormData> {

    init(state: DefaultFormWizardState, stylistPath: String, router: GenericFormRouter) {
        super.init(page: GenericForm.Page<AnyFormData>(id: UUID().uuidString,
                                                       sections: []),
                   data: CurrentValueSubject(AnyFormData(data: [:])),
                   rules: [:],
                   router: router,
                   stylistPath: stylistPath)

        switch state {
        case .loading:
            self.page = .loading(GenericForm.Page<AnyFormData>(id: UUID().uuidString,
                                                               title: "Loading state",
                                                               sections: [
                                                                GenericForm.Section(fields: [.loading, .loading, .loading, .loading, .loading, .loading])
                                                               ]))
        case .error(let error):
            self.page = .failed(error)
        }
    }
}

private extension GenericForm.Field where Object == AnyFormData {
    static var loading: Self {
        return GenericForm.Field(id: UUID().uuidString) { _, _, _, _ in
            FormField(title: "Loading",
                      tag: "TAG") {
                HStack {
                    Text("Loading here")
                    Spacer()
                }.padding(.horizontal)
            }
        }
    }
}
