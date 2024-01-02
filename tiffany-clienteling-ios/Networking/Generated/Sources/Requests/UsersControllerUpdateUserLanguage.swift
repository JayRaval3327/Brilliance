/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Update the current user language
/// @description Update the current user language
struct UsersControllerUpdateUserLanguage: TargetType {
    ///the language
    let language: String

    init(language: String) {
        self.language = language
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/users/v1/users/language/{language}"
        let formatter = PathFormatter()
        let languageSafe = formatter.format(value: self.language)
        path = path.replacingOccurrences(of: "{language}", with: languageSafe)
        return path
    }

    var method: Moya.Method {
        return .patch
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("UsersControllerUpdateUserLanguage").url
    }
}

extension UsersControllerUpdateUserLanguage: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

