/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get the preference form schema by its id.
/// @description Get the preference form schema by its id.
struct PreferencesControllerGetFormSchemaByResourceId: TargetType {
    ///The ID of the recordType
    let recordTypeId: String
    ///The preference ID to get details of
    let preferenceId: String
    ///The returned content's expected language. 
    /// The format is defined by RFC-4646: https://tools.ietf.org/html/rfc4646
    /// If the server is unable to honour this language it will return the content in the default language.
    let acceptLanguage: String?

    init(recordTypeId: String, preferenceId: String, acceptLanguage: String?) {
        self.recordTypeId = recordTypeId
        self.preferenceId = preferenceId
        self.acceptLanguage = acceptLanguage
    }

    var headers: [String: String]? {
        return [
            "Accept-Language": self.acceptLanguage
        ].compactMapValues { $0 }
    }

    var path: String {
        var path = "/clients/v1/clients/preferences/forms/schema/{recordTypeId}/{preferenceId}"
        let formatter = PathFormatter()
        let recordTypeIdSafe = formatter.format(value: self.recordTypeId)
        path = path.replacingOccurrences(of: "{recordTypeId}", with: recordTypeIdSafe)
        let preferenceIdSafe = formatter.format(value: self.preferenceId)
        path = path.replacingOccurrences(of: "{preferenceId}", with: preferenceIdSafe)
        return path
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("PreferencesControllerGetFormSchemaByResourceId").url
    }
}

extension PreferencesControllerGetFormSchemaByResourceId: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

