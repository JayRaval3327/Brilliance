// Copyright © 2021 LVMH. All rights reserved.

import Foundation

struct AppointmentDetailsFormData {

    var clientID: String
    var clientName: String
    var advisor: SelectedAvatar?
    var service: String
    var type: String
    var store: String
    var date: String
    var notes: String

    init(from displayable: AppointmentDetailsDisplayable) {
        self.clientID = displayable.clientID
        self.clientName = displayable.clientName
        self.advisor = displayable.advisor
        self.service = displayable.service.title
        self.type = displayable.type.title
        self.store = displayable.store.title
        self.date = DateAndSlotFormatter().string(for: displayable.date) ?? ""
        self.notes = displayable.notes ?? ""
    }

    func getPage(shouldAllowClient360Navigation: Bool) -> GenericForm.Page<AppointmentDetailsFormData> {
        let clientField: GenericForm.Field<AppointmentDetailsFormData> = {
            if shouldAllowClient360Navigation {
                let action = ActionType.routeDescriptorProvider(routeDescriptorFactory: { _ in
                    Client360RouteDescriptor(clientID: self.clientID, clientName: self.clientName)
                }, preferredPresentationStyle: .push)
                return .actionText(id: "clientName",
                                   title: AppointmentFormLabels.clientFieldTitle,
                                   actionType: action,
                                   keyPath: \.clientName)
            } else {
                return .text(id: "clientName",
                             title: AppointmentFormLabels.clientFieldTitle,
                             keyPath: \.clientName)
            }
        }()

        let sections: [GenericForm.Section<AppointmentDetailsFormData>] = [
            .init(fields: [
                .text(id: "store",
                      title: AppointmentFormLabels.storeFieldTitle,
                      keyPath: \.store)
            ]),
            .init(fields: [
                clientField,
                .selectAvatar(id: "advisor",
                              title: AppointmentFormLabels.advisorFieldTitle,
                              placeholder: AppointmentFormLabels.advisorFieldPlaceholder,
                              pickerNoteTitle: AppointmentFormLabels.advisorPickerNoteTitle,
                              pickerNoteSubtitle: AppointmentFormLabels.advisorPickerNoteSubtitle,
                              stylistSection: "",
                              options: [],
                              keyPath: \.advisor),
                .text(id: "type",
                      title: AppointmentFormLabels.typeFieldTitle,
                      keyPath: \.type),
                .text(id: "service",
                      title: AppointmentFormLabels.serviceFieldTitle,
                      keyPath: \.service),
                .text(id: "date",
                      title: AppointmentFormLabels.dateFieldTitle,
                      keyPath: \.date)
            ]),
            .init(fields: [
                .textArea(id: "notes",
                          title: AppointmentFormLabels.notesFieldTitle,
                          keyPath: \.notes)
            ])
        ]

        return GenericForm.Page(id: UUID().uuidString, sections: sections)
    }
}
