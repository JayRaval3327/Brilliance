/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get a Specified Widget
/// @description Get a Specified Widget
struct UsersControllerGetOneWidget: TargetType {
    ///The widget ID
    let widgetId: String
    ///The returned content's expected language. 
    /// The format is defined by RFC-4646: https://tools.ietf.org/html/rfc4646
    /// If the server is unable to honour this language it will return the content in the default language.
    let acceptLanguage: String?

    init(widgetId: String, acceptLanguage: String?) {
        self.widgetId = widgetId
        self.acceptLanguage = acceptLanguage
    }

    var headers: [String: String]? {
        return [
            "Accept-Language": self.acceptLanguage
        ].compactMapValues { $0 }
    }

    var path: String {
        var path = "/users/v1/widget/{widgetId}"
        let formatter = PathFormatter()
        let widgetIdSafe = formatter.format(value: self.widgetId)
        path = path.replacingOccurrences(of: "{widgetId}", with: widgetIdSafe)
        return path
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("UsersControllerGetOneWidget").url
    }
}

extension UsersControllerGetOneWidget: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

