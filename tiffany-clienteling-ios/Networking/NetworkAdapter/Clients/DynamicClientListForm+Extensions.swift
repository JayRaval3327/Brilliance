//
//  DynamicClientListForm+Extensions.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 20/06/2023.
//

import Foundation
import MaisonKit
// MARK: - Client List Form
extension DynamicClientListFormDisplayable {
    init(response: ClientListsFormsJSendSuccess) {
        let sections = response.result
        self.init(
            page: GenericForm.Page(id: "dynamic", sections: sections.map(GenericForm.Section.init)),
            rules: .create(sections: sections),
            data: AnyFormData(data: sections.formFieldAsDynamicData)
        )
    }
    
    static var clientListNameSection: GenericForm.Section<AnyFormData> {
        GenericForm.Section(title: "General", fields: [
            .text(id: Constants.listNameKey,
                  title: Labels.listNameFieldTitle,
                  placeHolder: Labels.listNamePlaceholder,
                  validator: .required,
                  keyPath: \AnyFormData.listName)
        ])
    }

    private enum Labels {
        static let listNameFieldTitle = MKLocalizedString("list.form-field.list-name.title", comment: "Title for the name field in the form")
        static let listNamePlaceholder = MKLocalizedString("list.form-field.list-name.placeholder", comment: "Placeholder for title for creating a new list")
        static let selectedClientsFieldTitle = MKLocalizedString("list.form-field.selected-clients.title", comment: "Title for the selected clients field in the form")
    }
    private enum Constants {
        static let listNameKey = "listName"
    }
}

extension Array where Element == FormSchemaSection {
    var formFieldAsDynamicData: [String: Any] {
        return FormSchema(pages: [FormSchemaPage(pageId: 0, sections: self)]).formFieldsAsDynamicData
    }
}
