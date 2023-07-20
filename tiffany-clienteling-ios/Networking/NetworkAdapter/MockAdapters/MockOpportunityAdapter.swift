//
//  MockOpportunityAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-07.
//

import Foundation
import Combine
import MaisonKit
import SwiftUI
import StylableSwiftUI

struct MockOpportunityAdapter {

    public init() {}
    
    private enum OpportunityFormFieldKeys {
        static let owner = "owner"
        static let type = "type"
        static let name = "name"
        static let closeDate = "closeDate"
        static let amount = "amount"
        static let stage = "stage"
        static let lostReason = "lostReason"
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
                    .text(id: "lostReason", title: "Lost Reason", placeHolder: "Enter Reason", validator: .none,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.lostReason]),
                    .text(id: "description", title: "Description", placeHolder: "Write your Comment Here", validator: .none,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.description])
                ]),
            ])
    }
    
    private func getDetailsFormPage() -> GenericForm.Page<AnyFormData> {
        GenericForm.Page(
            id: UUID().uuidString,
            sections: [
                GenericForm.Section(title: nil, fields: [
                    .text(id: "opportunityOwner", title: "Owner", keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.owner]),
                    .text(id: "type", title: "Type", keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.type]),
                    .text(id: "opportunityName", title: "Opportunity Name", keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.name])
                ]),
                GenericForm.Section(title: "Details", fields: [
                    .text(id: "closeDate", title: "Close Date", keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.closeDate]),
                    .text(id: "amount", title: "Amount", validator: .none,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.amount]),
                    .text(id: "stage", title: "Stage", validator: .none,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.stage]),
                    .text(id: "lostReason", title: "Lost Reason", validator: .none,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.lostReason]),
                    .text(id: "description", title: "Description", validator: .none,  keyPath: \AnyFormData[dynamicMember: OpportunityFormFieldKeys.description])
                ]),
            ])
    }
    
    func getOpprtunityForm(clientId: String, opportunityId: String?) -> AnyPublisher<Result<DynamicOpportunityFormDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        
        var data = AnyFormData(data: [:])
        
        if let opportunityId{
            data = AnyFormData(data: [
                OpportunityFormFieldKeys.name: "Title Test",
                OpportunityFormFieldKeys.description: "Description Test",
                OpportunityFormFieldKeys.amount: "1200"
            ])
        }
        
        let form = DynamicOpportunityFormDisplayable(
            page: self.getFormPage(),
            data: data)
        
        return Just(.success(form))
            .delay(for: .milliseconds(10), scheduler: DispatchQueue.main)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
//    func getOpportunities() -> ClientOpportunitiesDisplayable{
//        let opportunities = [Opportunity(id: UUID().uuidString, title: "Opportunity 1", description: "Subtitle 1", amount: "7635", tag: "Intent to purchase"),
//                             Opportunity(id: UUID().uuidString, title: "Opportunity 2", description: "Subtitle 2", amount: "14200", tag: "Closed"),
//                             Opportunity(id: UUID().uuidString, title: "Opportunity 3", description: "Subtitle 3", amount: "7635", tag: "Intent to purchase")]
//
//        return ClientOpportunitiesDisplayable(id: UUID().uuidString, opportunities: opportunities)
//    }
    
//    func getClientOpportunities() -> AnyPublisher<Result<ClientOpportunitiesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
//        let opportunity = self.getOpportunities()
//        
//        return Just(.success(opportunity))
//            .delay(for: .milliseconds(10), scheduler: DispatchQueue.main)
//            .setFailureType(to: Error.self)
//            .eraseToAnyPublisher()
//    }
    
    func getOpprtunityDetailsForm(clientId: String, opportunityId: String) -> AnyPublisher<Result<DynamicOpportunityFormDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        let data = AnyFormData(data: [
            OpportunityFormFieldKeys.owner: "Jay",
            OpportunityFormFieldKeys.type: "-",
            OpportunityFormFieldKeys.name: "Title Test",
            OpportunityFormFieldKeys.description: "Description Test",
            OpportunityFormFieldKeys.closeDate: "Sep 17, 2021",
            OpportunityFormFieldKeys.stage : "-",
            OpportunityFormFieldKeys.lostReason : "-",
            OpportunityFormFieldKeys.amount: "1200"
        ])
        
        let form = DynamicOpportunityFormDisplayable(
            page: self.getDetailsFormPage(),
            data: data
        )
        return Just(.success(form))
            .delay(for: .milliseconds(10), scheduler: DispatchQueue.main)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
}
