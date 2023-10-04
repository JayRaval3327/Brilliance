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

    private var advisorName: String

    init(from displayable: AppointmentDetailsDisplayable) {
        self.clientID = displayable.clientID
        self.clientName = displayable.clientName
        self.advisor = displayable.advisor
        self.service = displayable.service.title
        self.type = displayable.type.title
        self.store = displayable.store.title
        self.date = DateAndSlotFormatter().string(for: displayable.date) ?? ""
        self.notes = displayable.notes ?? ""

        self.advisorName = self.advisor?.name ?? AppointmentFormLabels.unassignedAdvisorValue
    }

    // TODO: remove default value to `allowEditAdvisor` when we should have the option to edit the advisor field
    func getPage(allowClient360Navigation: Bool, allowEditAdvisor: Bool = false) -> GenericForm.Page<AppointmentDetailsFormData> {

        let clientField = self.getClientField(allowClient360Navigation: allowClient360Navigation)
        let advisorField = self.getAdvisorField(allowEditAdvisor: allowEditAdvisor)

        let sections: [GenericForm.Section<AppointmentDetailsFormData>] = [
            .init(fields: [
                .text(id: "store",
                      title: AppointmentFormLabels.storeFieldTitle,
                      keyPath: \.store),
                advisorField
            ]),
            .init(fields: [
                clientField,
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

    private func getClientField(allowClient360Navigation: Bool) -> GenericForm.Field<AppointmentDetailsFormData> {
        if allowClient360Navigation {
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
    }

    private func getAdvisorField(allowEditAdvisor: Bool) -> GenericForm.Field<AppointmentDetailsFormData> {
        if allowEditAdvisor {
            return .selectAvatar(id: "advisor",
                                 title: AppointmentFormLabels.advisorFieldTitle,
                                 placeholder: AppointmentFormLabels.advisorFieldPlaceholder,
                                 pickerNoteTitle: AppointmentFormLabels.advisorPickerNoteTitle,
                                 pickerNoteSubtitle: AppointmentFormLabels.advisorPickerNoteSubtitle,
                                 stylistSection: "",
                                 options: [],
                                 keyPath: \.advisor)
        } else {
            return .text(id: "advisor",
                         title: AppointmentFormLabels.advisorFieldTitle,
                         keyPath: \.advisorName)
        }
    }
}
