/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Update opportunity's products
/// @description Update opportunity's products
struct OpportunitiesControllerUpdateProducts: TargetType {
    ///The opportunity ID to update
    let opportunityId: String
    ///The returned content's expected language. 
    /// The format is defined by RFC-4646: https://tools.ietf.org/html/rfc4646
    /// If the server is unable to honour this language it will return the content in the default language.
    let acceptLanguage: String?
    let contentType: String
    let body: PutOpportunityProducts?

    init(opportunityId: String, acceptLanguage: String?, contentType: String = "application/json", body: PutOpportunityProducts?) {
        self.opportunityId = opportunityId
        self.acceptLanguage = acceptLanguage
        self.contentType = contentType
        self.body = body
    }

    var headers: [String: String]? {
        return [
            "Accept-Language": self.acceptLanguage,"Content-Type": self.contentType
        ].compactMapValues { $0 }
    }

    var path: String {
        var path = "/client360/v2/opportunities/{opportunityId}/products"
        let formatter = PathFormatter()
        let opportunityIdSafe = formatter.format(value: self.opportunityId)
        path = path.replacingOccurrences(of: "{opportunityId}", with: opportunityIdSafe)
        return path
    }

    var method: Moya.Method {
        return .put
    }

    var task: Task {
        return .requestCustomJSONEncodable(self.body, encoder: JSONEncoder.withISO8601Date)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("OpportunitiesControllerUpdateProducts").url
    }
}

extension OpportunitiesControllerUpdateProducts: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

