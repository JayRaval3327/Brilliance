/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get the opportunity form schema by its id.
/// @description Get the opportunity form schema by its id.
struct OpportunitiesControllerGetFormSchemaByResourceId: TargetType {
    ///The opportunity ID to get details of
    let opportunityId: String
    ///The returned content's expected language. 
    /// The format is defined by RFC-4646: https://tools.ietf.org/html/rfc4646
    /// If the server is unable to honour this language it will return the content in the default language.
    let acceptLanguage: String?

    init(opportunityId: String, acceptLanguage: String?) {
        self.opportunityId = opportunityId
        self.acceptLanguage = acceptLanguage
    }

    var headers: [String: String]? {
        return [
            "Accept-Language": self.acceptLanguage
        ].compactMapValues { $0 }
    }

    var path: String {
        var path = "/client360/v1/opportunities/forms/schema/{opportunityId}"
        let formatter = PathFormatter()
        let opportunityIdSafe = formatter.format(value: self.opportunityId)
        path = path.replacingOccurrences(of: "{opportunityId}", with: opportunityIdSafe)
        return path
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        return .requestPlain
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("OpportunitiesControllerGetFormSchemaByResourceId").url
    }
}

extension OpportunitiesControllerGetFormSchemaByResourceId: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

