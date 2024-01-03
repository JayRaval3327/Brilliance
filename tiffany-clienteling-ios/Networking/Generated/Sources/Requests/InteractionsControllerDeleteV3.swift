/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Delete an interaction.
/// @description Delete an interaction.
struct InteractionsControllerDeleteV3: TargetType {
    ///Interaction id.
    let interactionId: String

    init(interactionId: String) {
        self.interactionId = interactionId
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/outreach/v3/interactions/{interactionId}"
        let formatter = PathFormatter()
        let interactionIdSafe = formatter.format(value: self.interactionId)
        path = path.replacingOccurrences(of: "{interactionId}", with: interactionIdSafe)
        return path
    }

    var method: Moya.Method {
        return .delete
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("InteractionsControllerDeleteV3").url
    }
}

extension InteractionsControllerDeleteV3: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

