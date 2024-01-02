/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Update interaction.
/// @description Update interaction.
struct InteractionsControllerUpdateInteractionV3: TargetType {
    ///Interaction id.
    let interactionId: String
    let contentType: String
    let body: PatchInteractionBodyV3

    init(interactionId: String, contentType: String = "application/json", body: PatchInteractionBodyV3) {
        self.interactionId = interactionId
        self.contentType = contentType
        self.body = body
    }

    var headers: [String: String]? {
        return [
            "Content-Type": self.contentType
        ].compactMapValues { $0 }
    }

    var path: String {
        var path = "/outreach/v3/interactions/{interactionId}"
        let formatter = PathFormatter()
        let interactionIdSafe = formatter.format(value: self.interactionId)
        path = path.replacingOccurrences(of: "{interactionId}", with: interactionIdSafe)
        return path
    }

    var method: Moya.Method {
        return .patch
    }

    var task: Task {
        return .requestCustomJSONEncodable(self.body, encoder: JSONEncoder.withISO8601Date)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("InteractionsControllerUpdateInteractionV3").url
    }
}

extension InteractionsControllerUpdateInteractionV3: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

