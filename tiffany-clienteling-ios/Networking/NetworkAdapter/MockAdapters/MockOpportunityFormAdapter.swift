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
    
    static var clientLists = [ClientListDisplayable]()
    
    public init() {}
    
    private func getFormPage() -> GenericForm.Page<AnyFormData> {
        GenericForm.Page(
            id: UUID().uuidString,
            sections: [
                GenericForm.Section(title: "", fields: [
                    .nestedSingleSelection(id: "selectType", title: "Select Type", items: [.init(id: "general", title: "General"), .init(id: "highJewellery", title: "High Jewellery"), .init(id: "le", title: "L&E")], placeholder: "Select Type", keyPath: \.type),
                    .text(id: "opportunityName", title: "Opportunity Name", validator: .required,  keyPath: \.opportunityName)
                ]),
                GenericForm.Section(title: "Details", fields: [
                    .date(id: "closeDate", title: "Close Date", placeholder: "Select close date", keyPath: \.closeDate),
                    .text(id: "amount", title: "Amount", placeHolder: "Enter Amount", validator: .none,  keyPath: \.amount),
                    .nestedSingleSelection(id: "stage", title: "Stage", items: [.init(id: "abc", title: "abc")], placeholder: "None", keyPath: \.stage),
                    .text(id: "lostReason", title: "Lost Reason", placeHolder: "Enter Reason", validator: .none,  keyPath: \.lastReason),
                    .text(id: "description", title: "Description", placeHolder: "Write your Comment Here", validator: .none,  keyPath: \.description)
                ]),
//                GenericForm.Section(title: "Products", fields: [])
            ])
    }
    
    func getOpprtunityForm(opportunityId: String?) -> AnyPublisher<Result<DynamicOpportunityFormDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        let data = AnyFormData(data: [:])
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
