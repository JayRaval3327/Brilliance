/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct UpdateInteractionStatus: Codable, Equatable {

    enum UpdateInteractionStatusAction: String, Codable, Equatable, CaseIterable {
        case updateInteractionStatus = "updateInteractionStatus"
    }

    enum UpdateInteractionStatusStatus: String, Codable, Equatable, CaseIterable {
        case validated = "validated"
    }

    let action: UpdateInteractionStatusAction
    let status: UpdateInteractionStatusStatus

    enum CodingKeys: String, CodingKey {
        case action = "action"
        case status = "status"
    }

    init(action: UpdateInteractionStatusAction, status: UpdateInteractionStatusStatus) {
        self.action = action
        self.status = status
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.mkDecode(UpdateInteractionStatusAction.self, forKey: .action)
        self.status = try container.mkDecode(UpdateInteractionStatusStatus.self, forKey: .status)
    }
}
