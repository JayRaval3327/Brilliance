//
//  TemplateSelectionAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-28.
//

import Foundation
import Combine
import MaisonKit

struct ReasonSelectionData {
    let appLanguage: String
    let reasons: [SelectionListItem]
}

/// A protocol to conform to to be able to retrieve outreach items
protocol TemplateSelectionAdapter {
    func getReasons() -> AnyPublisher<Result<ReasonSelectionData, ErrorDisplayable>, Error>
    func getTemplates(clientId: String) -> AnyPublisher<Result<ExtendedTemplatesDisplayable, ErrorDisplayable>, Error>
}
