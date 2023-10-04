// Copyright © 2021 LVMH. All rights reserved.

struct BookAppointmentFormData {

    enum FieldID {
        static let store = "store"
        static let advisor = "advisor"
        static let client = "client"
        static let type = "type"
        static let service = "service"
        static let date = "date"
        static let notes = "notes"
    }

    var store: SelectionListItem? {
        didSet {
            if self.store != oldValue {
                self.advisor = nil
                self.type = nil
                self.service = nil
            }
        }
    }
    var advisor: SelectedAvatar? {
        didSet {
            if self.advisor != oldValue {
                self.service = nil
            }
        }
    }
    var client: SelectedClient?
    var type: SelectionListItem?
    var service: SelectionListItem? {
        didSet {
            if self.service != oldValue {
                self.date = nil
            }
        }
    }
    var date: DateAndSlot?
    var notes: String = ""

    func getPage() -> GenericForm.Page<BookAppointmentFormData> {
        let sections: [GenericForm.Section<BookAppointmentFormData>] = [
            .init(fields: [
                self.getStoreField(options: []),
                self.getAdvisorField(options: [])
            ]),
            .init(fields: [
                self.getClientField(),
                self.getTypeField(options: []),
                self.getServiceField(options: []),
                self.getDateField(availableSlots: [:])
            ]),
            .init(fields: [
                .textArea(id: FieldID.notes,
                          title: AppointmentFormLabels.notesFieldTitle,
                          placeHolder: AppointmentFormLabels.notesFieldPlaceholder,
                          keyPath: \.notes)
            ])
        ]

        return GenericForm.Page(id: UUID().uuidString, sections: sections)
    }

    func getStoreField(options: [SelectionListItem]) -> GenericForm.Field<BookAppointmentFormData> {
        .inlineSingleSelection(id: FieldID.store,
                               title: AppointmentFormLabels.storeFieldTitle,
                               items: options,
                               placeholder: AppointmentFormLabels.storeFieldPlaceholder,
                               validator: .required,
                               keyPath: \.store)
    }

    func getAdvisorField(options: [SelectedAvatar]) -> GenericForm.Field<BookAppointmentFormData> {
        .selectAvatar(id: FieldID.advisor,
                      title: AppointmentFormLabels.advisorFieldTitle,
                      placeholder: AppointmentFormLabels.advisorFieldPlaceholder,
                      pickerNoteTitle: AppointmentFormLabels.advisorPickerNoteTitle,
                      pickerNoteSubtitle: AppointmentFormLabels.advisorPickerNoteSubtitle,
                      stylistSection: "clients/profile",
                      options: options,
                      validator: .required,
                      keyPath: \.advisor)
    }

    private func getClientField() -> GenericForm.Field<BookAppointmentFormData> {
        .selectClient(id: FieldID.client,
                      title: AppointmentFormLabels.clientFieldTitle,
                      placeholder: AppointmentFormLabels.clientFieldPlaceholder,
                      validator: .required,
                      keyPath: \.client)
    }

    func getTypeField(options: [SelectionListItem]) -> GenericForm.Field<BookAppointmentFormData> {
        .inlineSingleSelection(id: FieldID.type,
                               title: AppointmentFormLabels.typeFieldTitle,
                               items: options,
                               placeholder: AppointmentFormLabels.typeFieldPlaceholder,
                               validator: .required,
                               keyPath: \.type)
    }

    func getServiceField(options: [SelectionListItem]) -> GenericForm.Field<BookAppointmentFormData> {
        .inlineSingleSelection(id: FieldID.service,
                               title: AppointmentFormLabels.serviceFieldTitle,
                               items: options,
                               placeholder: AppointmentFormLabels.serviceFieldPlaceholder,
                               validator: .required,
                               keyPath: \.service)
    }

    func getDateField(availableSlots: [Date: CalendarSlotsDisplayable]) -> GenericForm.Field<BookAppointmentFormData> {
        .dateAndSlot(id: FieldID.date,
                     title: AppointmentFormLabels.dateFieldTitle,
                     availableSlotsClosure: { self.getAvailableSlots(for: $0, slots: availableSlots)},
                     shouldDisableDate: { self.shouldDisableDate(date: $0, slots: availableSlots)},
                     availableDateInterval: self.getAvailableDateInterval(slots: availableSlots),
                     placeholder: AppointmentFormLabels.dateFieldPlaceholder,
                     validator: .required,
                     keyPath: \.date)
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

    func getRules(allowClientSelection: Bool, allowAdvisorSelection: Bool) -> FieldRuleDictionary<BookAppointmentFormData> {
        return [
            FieldID.client: [
                .hide(if: { _, _ in !allowClientSelection })
            ],
            FieldID.advisor: [
                .hide(if: { _, _ in !allowAdvisorSelection }),
                .disable(if: { current, _ in current.store == nil }),
                .reload(fieldID: FieldID.advisor, if: { current, previous in
                    guard allowAdvisorSelection else { return false }
                    return current.store != nil && current.store != previous?.store
                })
            ],
            FieldID.type: [
                .disable(if: { current, _ in current.store == nil }),
                .reload(fieldID: FieldID.type, if: { current, previous in
                    return current.store != nil && current.store != previous?.store
                })
            ],
            FieldID.service: [
                .disable(if: { current, _ in allowAdvisorSelection ? (current.advisor == nil) : (current.store == nil) }),
                .reload(fieldID: FieldID.service, if: { current, previous in
                    if allowAdvisorSelection {
                        return current.advisor != nil && current.advisor != previous?.advisor
                    } else {
                        return current.store != nil && current.store != previous?.store
                    }
                })
            ],
            FieldID.date: [
                .disable(if: { current, _ in current.service == nil }),
                .reload(fieldID: FieldID.date, if: { current, previous in
                    return current.service != nil && current.service != previous?.service
                })
            ]
        ]
    }
}
