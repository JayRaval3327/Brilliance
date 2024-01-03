//
//  ManualInteractionFormData.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 03/01/2024.
//

import Foundation
import MaisonKit

struct ManualInteractionFormData {

    enum FieldID {
        static let advisor = "advisor"
        static let reason = "reason"
        static let date = "date"
        static let time = "time"
        static let channel = "channel"
        static let notes = "notes"
        static let subject = "subject"
    }

    var advisor: SelectedAvatar?
    var reason: SelectionListItem?
    var date: DateContext?
    var time: DateContext?
    var channel: SelectionListItem?
    var subject: String = ""
    var notes: String = ""
    
    func getPage() -> GenericForm.Page<ManualInteractionFormData> {
        let sections: [GenericForm.Section<ManualInteractionFormData>] = [
            .init(fields: [
                .text(id: FieldID.subject, 
                      title: ManualInteractionFormLabels.subjectFieldTitle,
                      placeHolder: ManualInteractionFormLabels.subjectFieldPlaceholder, 
                      keyPath: \.subject),
                self.getReasonField(options: []),
                self.getAdvisorField(options: []),
                .date(id: FieldID.date,
                      title: ManualInteractionFormLabels.dateFieldTitle,
                      placeholder: ManualInteractionFormLabels.dateFieldPlaceholder,
                      validator: .required,
                      keyPath: \.date),
                .time(id: FieldID.time, 
                      title: ManualInteractionFormLabels.timeFieldTitle,
                      placeholder: ManualInteractionFormLabels.timeFieldPlaceholder,
                      validator: .required,
                      keyPath: \.time),
                self.getChannelField(options: []),
                .textArea(id: FieldID.notes,
                          title: ManualInteractionFormLabels.notesFieldTitle,
                          placeHolder: ManualInteractionFormLabels.notesFieldPlaceholder,
                          keyPath: \.notes)
            ])
        ]

        return GenericForm.Page(id: UUID().uuidString, sections: sections)
    }
    func getReasonField(options: [SelectionListItem]) -> GenericForm.Field<Self> {
        .inlineSingleSelection(id: FieldID.reason,
                               title: ManualInteractionFormLabels.reasonFieldTitle,
                               items: options,
                               placeholder: ManualInteractionFormLabels.reasonFieldPlaceholder,
                               keyPath: \.reason)
    }
    
    func getChannelField(options: [SelectionListItem]) -> GenericForm.Field<Self> {
        .inlineSingleSelection(id: FieldID.channel,
                               title: ManualInteractionFormLabels.channelFieldTitle,
                               items: options,
                               placeholder: ManualInteractionFormLabels.channelFieldPlaceholder,
                               keyPath: \.channel)
    }
    
    func getAdvisorField(options: [SelectedAvatar]) -> GenericForm.Field<Self> {
        .selectAvatar(id: FieldID.advisor,
                      title: ManualInteractionFormLabels.advisorFieldTitle,
                      placeholder: ManualInteractionFormLabels.advisorFieldPlaceholder,
                      pickerNoteTitle: ManualInteractionFormLabels.advisorPickerNoteTitle,
                      pickerNoteSubtitle: ManualInteractionFormLabels.advisorPickerNoteSubtitle,
                      stylistSection: "clients/profile",
                      options: options,
                      validator: .required,
                      keyPath: \.advisor)
    }
}
