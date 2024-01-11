//
//  OfflineInteractionFormData.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 03/01/2024.
//

import Foundation
import MaisonKit

struct OfflineInteractionFormData {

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
    
    func getPage() -> GenericForm.Page<OfflineInteractionFormData> {
        let sections: [GenericForm.Section<OfflineInteractionFormData>] = [
            .init(fields: [
                self.getAdvisorField(options: []),
                .text(id: FieldID.subject,
                      title: OfflineInteractionFormLabels.subjectFieldTitle,
                      placeHolder: OfflineInteractionFormLabels.subjectFieldPlaceholder,
                      keyPath: \.subject),
                self.getReasonField(options: []),
                .date(id: FieldID.date,
                      title: OfflineInteractionFormLabels.dateFieldTitle,
                      placeholder: OfflineInteractionFormLabels.dateFieldPlaceholder,
                      validator: .required,
                      keyPath: \.date),
                .time(id: FieldID.time, 
                      title: OfflineInteractionFormLabels.timeFieldTitle,
                      placeholder: OfflineInteractionFormLabels.timeFieldPlaceholder,
                      validator: .required,
                      keyPath: \.time),
                self.getChannelField(options: []),
                .textArea(id: FieldID.notes,
                          title: OfflineInteractionFormLabels.notesFieldTitle,
                          placeHolder: OfflineInteractionFormLabels.notesFieldPlaceholder,
                          keyPath: \.notes)
            ])
        ]

        return GenericForm.Page(id: UUID().uuidString, sections: sections)
    }
    func getReasonField(options: [SelectionListItem]) -> GenericForm.Field<Self> {
        .inlineSingleSelection(id: FieldID.reason,
                               title: OfflineInteractionFormLabels.reasonFieldTitle,
                               items: options,
                               placeholder: OfflineInteractionFormLabels.reasonFieldPlaceholder,
                               validator: .required,
                               keyPath: \.reason)
    }
    
    func getChannelField(options: [SelectionListItem]) -> GenericForm.Field<Self> {
        .inlineSingleSelection(id: FieldID.channel,
                               title: OfflineInteractionFormLabels.channelFieldTitle,
                               items: options,
                               placeholder: OfflineInteractionFormLabels.channelFieldPlaceholder,
                               validator: .required,
                               keyPath: \.channel)
    }
    
    func getAdvisorField(options: [SelectedAvatar]) -> GenericForm.Field<Self> {
        .selectAvatar(id: FieldID.advisor,
                      title: OfflineInteractionFormLabels.advisorFieldTitle,
                      placeholder: OfflineInteractionFormLabels.advisorFieldPlaceholder,
                      pickerNoteTitle: OfflineInteractionFormLabels.advisorPickerNoteTitle,
                      pickerNoteSubtitle: OfflineInteractionFormLabels.advisorPickerNoteSubtitle,
                      stylistSection: "clients/profile",
                      options: options,
                      validator: .required,
                      keyPath: \.advisor)
    }
}
