//
//  TemplateSelectionAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-28.
//

import Foundation
import Combine
import MaisonKit

/// A protocol to conform to to be able to retrieve outreach items
public protocol TemplateSelectionAdapter {
    func getReasons() -> AnyPublisher<Result<ReasonsDisplayable, ErrorDisplayable>, Error>
}
