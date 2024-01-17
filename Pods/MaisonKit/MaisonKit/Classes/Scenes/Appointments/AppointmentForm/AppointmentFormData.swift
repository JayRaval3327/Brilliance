// Copyright © 2021 LVMH. All rights reserved.

import Foundation

struct AppointmentFormData {

    enum FieldID {
        static let advisor = "advisor"
        static let type = "type"
        static let date = "date"
        static let notes = "notes"
    }

    var clientID: String
    var clientName: String
    var advisor: SelectedAvatar?
    var service: SelectionListItem?
    var type: SelectionListItem?
    var store: SelectionListItem?
    var date: DateAndSlot?
    var notes: String
    var isEditable: Bool

    private var advisorName: String

    init(from displayable: AppointmentDetailsDisplayable) {
        self.clientID = displayable.clientID
        self.clientName = displayable.clientName
        self.advisor = displayable.advisor
        self.service = displayable.service
        self.type = displayable.type
        self.store = displayable.store
        self.date = displayable.date
        self.notes = displayable.notes ?? ""
        self.advisorName = self.advisor?.name ?? AppointmentFormLabels.unassignedAdvisorValue
        self.isEditable = displayable.isEditable
    }

    func getPage(allowClient360Navigation: Bool, allowEditAdvisor: Bool, advisors: [SelectedAvatar] = []) -> GenericForm.Page<AppointmentFormData> {

        let clientField = self.getClientField(allowClient360Navigation: allowClient360Navigation)
        let advisorField = self.getAdvisorField(allowEditAdvisor: allowEditAdvisor, options: advisors)

        let sections: [GenericForm.Section<AppointmentFormData>] = [
            .init(fields: [
                .bestFitSingleSelection(id: "store",
                                        title: AppointmentFormLabels.storeFieldTitle,
                                        items: [store].compactMap({$0}),
                                        keyPath: \.store),
                advisorField
            ]),
            .init(fields: [
                clientField,
                .bestFitSingleSelection(id: "type",
                                        title: AppointmentFormLabels.typeFieldTitle,
                                        items: [type].compactMap({$0}),
                                        keyPath: \.type),
                .bestFitSingleSelection(id: "service",
                                        title: AppointmentFormLabels.serviceFieldTitle,
                                        items: [service].compactMap({$0}),
                                        keyPath: \.service),
                self.getDateField(availableSlots: [:])
            ]),
            .init(fields: [
                .textArea(id: "notes",
                          title: AppointmentFormLabels.notesFieldTitle,
                          keyPath: \.notes)
            ])
        ]

        return GenericForm.Page(id: UUID().uuidString, sections: sections)
    }

    private func getAvailableSlots(for date: Date, slots: [Date: CalendarSlotsDisplayable]) -> CalendarSlotsDisplayable {
        return slots[date] ?? CalendarSlotsDisplayable(slots: [], numberOfIndicators: 0)
    }

    private func shouldDisableDate(date: Date, slots: [Date: CalendarSlotsDisplayable]) -> Bool {
        return self.getAvailableSlots(for: date, slots: slots).slots.isEmpty
    }

    private func getAvailableDateInterval(slots: [Date: CalendarSlotsDisplayable]) -> DateInterval {
        let dates = slots.keys.sorted { $0 < $1 }
        return DateInterval(start: dates.first ?? Date(), end: dates.last ?? Date())
    }

    private func getClientField(allowClient360Navigation: Bool) -> GenericForm.Field<AppointmentFormData> {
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

    func getAdvisorField(allowEditAdvisor: Bool, options: [SelectedAvatar] = []) -> GenericForm.Field<AppointmentFormData> {
        if allowEditAdvisor {
            return .selectAvatar(id: "advisor",
                                 title: AppointmentFormLabels.advisorFieldTitle,
                                 placeholder: AppointmentFormLabels.editAdvisorFieldPlaceholder,
                                 pickerNoteTitle: AppointmentFormLabels.advisorPickerNoteTitle,
                                 pickerNoteSubtitle: AppointmentFormLabels.advisorPickerNoteSubtitle,
                                 stylistSection: "",
                                 options: options,
                                 selectFirstAvatar: true,
                                 keyPath: \.advisor)
        } else {
            return .text(id: "advisor",
                         title: AppointmentFormLabels.advisorFieldTitle,
                         keyPath: \.advisorName)
        }
    }

    func getTypeField(options: [SelectionListItem]) -> GenericForm.Field<AppointmentFormData> {
        .inlineSingleSelection(id: "type",
                               title: AppointmentFormLabels.typeFieldTitle,
                               items: options,
                               placeholder: AppointmentFormLabels.typeFieldPlaceholder,
                               validator: .required,
                               keyPath: \.type)
    }

    func getDateField(availableSlots: [Date: CalendarSlotsDisplayable]) -> GenericForm.Field<AppointmentFormData> {
        .dateAndSlot(id: "date",
                     title: AppointmentFormLabels.dateFieldTitle,
                     availableSlotsClosure: { self.getAvailableSlots(for: $0, slots: availableSlots)},
                     shouldDisableDate: { self.shouldDisableDate(date: $0, slots: availableSlots)},
                     availableDateInterval: self.getAvailableDateInterval(slots: availableSlots),
                     placeholder: AppointmentFormLabels.dateFieldPlaceholder,
                     validator: .required,
                     keyPath: \.date)
    }
}
