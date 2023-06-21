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

struct MockOpportunityFormAdapter: OpportunityFormAdapter {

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
                GenericForm.Section(title: nil, fields: [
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
    
    func getOpprtunityForm(clientId: String) -> AnyPublisher<Result<DynamicOpportunityFormDisplayable, MaisonKit.ErrorDisplayable>, Error> {

        let form = DynamicOpportunityFormDisplayable(
            page: self.getFormPage(),
            data: AnyFormData(data: [:])
        )
        return Just(.success(form))
            .delay(for: .milliseconds(10), scheduler: DispatchQueue.main)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
    func getOpprtunityEditForm(clientId: String, opportunityId: String) -> AnyPublisher<Result<DynamicOpportunityFormDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        
        let data = AnyFormData(data: [
            OpportunityFormFieldKeys.name: "Title Test",
            OpportunityFormFieldKeys.description: "Description Test",
            OpportunityFormFieldKeys.amount: "1200"
        ])
        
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
