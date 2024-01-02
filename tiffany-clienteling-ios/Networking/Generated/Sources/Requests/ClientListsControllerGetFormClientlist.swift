/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get filter values for a specific client list.
/// @description Get filter values for a specific client list.
struct ClientListsControllerGetFormClientlist: TargetType {
    ///The Id of the clientlist
    let clientlistId: String

    init(clientlistId: String) {
        self.clientlistId = clientlistId
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/clientlists/v1/lists/clients/form/ios/{clientlistId}"
        let formatter = PathFormatter()
        let clientlistIdSafe = formatter.format(value: self.clientlistId)
        path = path.replacingOccurrences(of: "{clientlistId}", with: clientlistIdSafe)
        return path
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("ClientListsControllerGetFormClientlist").url
    }
}

extension ClientListsControllerGetFormClientlist: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

