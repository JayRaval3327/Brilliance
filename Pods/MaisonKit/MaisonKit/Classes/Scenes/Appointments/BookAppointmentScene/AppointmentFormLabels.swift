// Copyright © 2022 LVMH. All rights reserved.

import Foundation

enum AppointmentFormLabels {
    static let storeFieldTitle = MKLocalizedString("appointment-form.field.store.title",
                                                   comment: "Title for appointment form store field")
    static let storeFieldPlaceholder = MKLocalizedString("appointment-form.field.store.placeholder",
                                                         comment: "Placeholder for appointment form store field")
    static let advisorFieldTitle = MKLocalizedString("appointment-form.field.advisor.title",
                                                     comment: "Title for appointment form advisor field")
    static let advisorFieldPlaceholder = MKLocalizedString("appointment-form.field.advisor.placeholder",
                                                           comment: "Placeholder for appointment form advisor field")
    static let clientFieldTitle = MKLocalizedString("appointment-form.field.client.title",
                                                    comment: "Title for appointment form client field")
    static let clientFieldPlaceholder = MKLocalizedString("appointment-form.field.client.placeholder",
                                                          comment: "Placeholder for appointment form client field")
    static let typeFieldTitle = MKLocalizedString("appointment-form.field.appointment-type.title",
                                                  comment: "Title for appointment form type field")
    static let typeFieldPlaceholder = MKLocalizedString("appointment-form.field.appointment-type.placeholder",
                                                        comment: "Placeholder for appointment form type field")
    static let serviceFieldTitle = MKLocalizedString("appointment-form.field.service.title",
                                                     comment: "Title for appointment form service field")
    static let serviceFieldPlaceholder = MKLocalizedString("appointment-form.field.service.placeholder",
                                                           comment: "Placeholder for appointment form service field")
    static let dateFieldTitle = MKLocalizedString("appointment-form.field.date.title",
                                                  comment: "Title for appointment form date field")
    static let dateFieldPlaceholder = MKLocalizedString("appointment-form.field.date.placeholder",
                                                        comment: "Placeholder for appointment form date field")
    static let notesFieldTitle = MKLocalizedString("appointment-form.field.notes.title",
                                                   comment: "Title for appointment form notes field")
    static let notesFieldPlaceholder = MKLocalizedString("appointment-form.field.notes.placeholder",
                                                         comment: "Placeholder for appointment form notes field")
    static let advisorPickerNoteTitle = MKLocalizedString("advisor-picker.note.title",
                                                          comment: "This text will gives information about the task that will be fullfilled by the choosen advisor")
    static let advisorPickerNoteSubtitle = MKLocalizedString("advisor-picker.note.subtitle",
                                                             comment: "This text will gives information the fact that the list shows available advisors for that date & time")
    static let unassignedAdvisorValue = MKLocalizedString("appointment-form.field.advisor.value.unassigned",
                                                          comment: "The value for advisor field in appointment form in case of unassigned appointment")
    static let editAdvisorFieldPlaceholder = MKLocalizedString("appointment-form.field.edit.advisor.placeholder",
                                                               comment: "Placeholder to inform the user to select an advisor")
}
