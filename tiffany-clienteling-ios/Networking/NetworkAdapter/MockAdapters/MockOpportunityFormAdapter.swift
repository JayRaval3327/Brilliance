//
//  MockOpportunityFormAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-07.
//

import Foundation
import Combine
import MaisonKit
import SwiftUI
import StylableSwiftUI

struct MockOpportunityFormAdapter:AddOpportunityAdapter {
    
    public init() {}
    
    private enum OpportunityFormFieldKeys {
        static let type = "type"
        static let name = "name"
        static let closeDate = "closeDate"
        static let amount = "amount"
        static let stage = "stage"
        static let lastReason = "lastReason"
        static let description = "description"
    }
    
    private func getFormPage() -> GenericForm.Page<AnyFormData> {
        GenericForm.Page(
            id: UUID().uuidString,
            sections: [
                GenericForm.Section(title: "", fields: [
                    .nestedSingleSelection(id: "selectType", title: "Select Type", items: [.init(id: "general", title: "General"), .init(id: "highJewellery", title: "High Jewellery"), .init(id: "le", title: "L&E")], placeholder: "Select Type", keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.type]),
                    .text(id: "opportunityName", title: "Opportunity Name", validator: .required,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.name])
                ]),
                GenericForm.Section(title: "Details", fields: [
                    .date(id: "closeDate", title: "Close Date", placeholder: "Select close date", keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.closeDate]),
                    .text(id: "amount", title: "Amount", placeHolder: "Enter Amount", validator: .none,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.amount]),
                    .nestedSingleSelection(id: "stage", title: "Stage", items: [.init(id: "abc", title: "abc")], placeholder: "None", keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.stage]),
                    .text(id: "lostReason", title: "Lost Reason", placeHolder: "Enter Reason", validator: .none,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.lastReason]),
                    .text(id: "description", title: "Description", placeHolder: "Write your Comment Here", validator: .none,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.description])
                ]),
            ])
    }
    
    func getOpprtunityForm(opportunityId: String?, opportunity: opportunity?) -> AnyPublisher<Result<DynamicOpportunityFormDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        var data = AnyFormData(data: [:])
        
        if (opportunity != nil){
            data = AnyFormData(data: [
                OpportunityFormFieldKeys.name: opportunity?.title,
                OpportunityFormFieldKeys.description: opportunity?.description,
                OpportunityFormFieldKeys.amount: opportunity?.amount
            ])
        }
        
        let form = DynamicOpportunityFormDisplayable(
            page: self.getFormPage(),
            data: data
        )
        return Just(.success(form))
            .delay(for: .milliseconds(10), scheduler: DispatchQueue.main)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
}
