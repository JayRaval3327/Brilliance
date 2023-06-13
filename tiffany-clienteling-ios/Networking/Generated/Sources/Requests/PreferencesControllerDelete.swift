/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Delete a preference by preference id.
/// @description Delete a preference by preference id.
struct PreferencesControllerDelete: TargetType {
    ///The preference ID to delete.
    let preferenceId: String

    init(preferenceId: String) {
        self.preferenceId = preferenceId
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/clients/v1/clients/preferences/{preferenceId}"
        let formatter = PathFormatter()
        let preferenceIdSafe = formatter.format(value: self.preferenceId)
        path = path.replacingOccurrences(of: "{preferenceId}", with: preferenceIdSafe)
        return path
    }

    var method: Moya.Method {
        return .delete
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("PreferencesControllerDelete").url
    }
}

extension PreferencesControllerDelete: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

