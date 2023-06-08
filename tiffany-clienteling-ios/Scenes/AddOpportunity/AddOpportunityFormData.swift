//
//  AddOpportunityFormData.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Foundation
import MaisonKit

struct AddOpportunityFormData {

//    var clientId: String = ""
    var type: String = ""
    var opportunityName: String = ""
    var closeDate: String = ""
    var amount: String = ""
    var stage: String = ""
    var lastReason: String = ""
    var description: String = ""

    mutating func setData(displayable: FormOpportunityDisplayable) {
        self.type = displayable.type
        self.opportunityName = displayable.opportunityName
        self.closeDate = DateAndSlotFormatter().string(for: displayable.closeDate) ?? "" //displayable.closeDate
        self.amount = displayable.amount
        self.stage = displayable.stage
        self.lastReason = displayable.lastReason //DateAndSlotFormatter().string(for: displayable.date) ?? ""
        self.description = displayable.description
    }

//    func getFields() -> [GFField<AddOpportunityFormData>] {
//        var clientFields = [GFField<AddOpportunityFormData>]()
//
//        clientFields.append(contentsOf: [
//                .text(title: AppointmentFormLabels.topicFieldTitle,
//                      keyPath: \.topic),
//                .text(title: AppointmentFormLabels.typeFieldTitle,
//                      keyPath: \.type),
//                .text(title: AppointmentFormLabels.storeFieldTitle,
//                      keyPath: \.store),
//                .text(title: AppointmentFormLabels.dateFieldTitle,
//                      keyPath: \.date),
//                .textArea(title: AppointmentFormLabels.notesFieldTitle,
//                          keyPath: \.notes)
//            ]
//        )
//
//        return clientFields
//    }
}
