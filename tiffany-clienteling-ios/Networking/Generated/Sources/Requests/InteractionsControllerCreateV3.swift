/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Create an interaction.
/// @description Create an interaction.
struct InteractionsControllerCreateV3: TargetType {
    let contentType: String
    let body: CreateInteractionV3

    init(contentType: String = "application/json", body: CreateInteractionV3) {
        self.contentType = contentType
        self.body = body
    }

    var headers: [String: String]? {
        return [
            "Content-Type": self.contentType
        ].compactMapValues { $0 }
    }

    var path: String {
        return "/outreach/v3/interactions"
    }

    var method: Moya.Method {
        return .post
    }

    var task: Task {
        return .requestCustomJSONEncodable(self.body, encoder: JSONEncoder.withISO8601Date)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("InteractionsControllerCreateV3").url
    }
}

extension InteractionsControllerCreateV3: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

