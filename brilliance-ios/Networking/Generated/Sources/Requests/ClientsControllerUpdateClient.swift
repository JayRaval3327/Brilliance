/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Update some client fields.
/// @description Update some client fields.
struct ClientsControllerUpdateClient: TargetType {
    ///The client ID to update
    let clientId: String
    let patchOrPostClient: [ClientChanges]

    init(clientId: String, patchOrPostClient: [ClientChanges]) {
        self.clientId = clientId
        self.patchOrPostClient = patchOrPostClient
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/clients/v1/clients/{clientId}"
        let formatter = PathFormatter()
        let clientIdSafe = formatter.format(value: self.clientId)
        path = path.replacingOccurrences(of: "{clientId}", with: clientIdSafe)
        return path
    }

    var method: Moya.Method {
        return .patch
    }

    var task: Task {
        return .requestCustomJSONEncodable(self.patchOrPostClient, encoder: JSONEncoder.withISO8601Date)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("ClientsControllerUpdateClient").url
    }
}

extension ClientsControllerUpdateClient: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

