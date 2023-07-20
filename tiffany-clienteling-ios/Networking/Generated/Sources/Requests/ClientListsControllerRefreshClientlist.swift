/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Refresh clientlist
/// @description Refresh clientlist
struct ClientListsControllerRefreshClientlist: TargetType {
    ///The Id of the clientlist
    let listId: String

    init(listId: String) {
        self.listId = listId
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/clientlists/v1/lists/clients/refresh/{listId}"
        let formatter = PathFormatter()
        let listIdSafe = formatter.format(value: self.listId)
        path = path.replacingOccurrences(of: "{listId}", with: listIdSafe)
        return path
    }

    var method: Moya.Method {
        return .post
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("ClientListsControllerRefreshClientlist").url
    }
}

extension ClientListsControllerRefreshClientlist: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

