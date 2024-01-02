/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get the opportunity form schema
/// @description Get the opportunity form schema.
struct OpportunitiesControllerGetFormSchema: TargetType {
    ///CRM field name used to populated the corresponding form field.
    let cRMFieldName: String?
    ///Value used to search for clients. It will be populated in a form field.
    let searchValue: String?
    ///The returned content's expected language. 
    /// The format is defined by RFC-4646: https://tools.ietf.org/html/rfc4646
    /// If the server is unable to honour this language it will return the content in the default language.
    let acceptLanguage: String?

    init(cRMFieldName: String?, searchValue: String?, acceptLanguage: String?) {
        self.cRMFieldName = cRMFieldName
        self.searchValue = searchValue
        self.acceptLanguage = acceptLanguage
    }

    var headers: [String: String]? {
        return [
            "Accept-Language": self.acceptLanguage
        ].compactMapValues { $0 }
    }

    var path: String {
        return "/client360/v1/opportunities/forms/schema"
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        // Formatting request parameters is tricky business because Moya (or Alamofire?) doesn't have the ability to format
        // each parameter individually. So we always format the value beforehand and then pass it into the url encoder
        let queryEncoder = URLQueryEncoder()
        queryEncoder.dateEncodingStrategy = .formatted(DateFormatter.iso8601Full)
        queryEncoder.encode(self.cRMFieldName,
                            forKey: "CRMFieldName",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.searchValue,
                            forKey: "searchValue",
                            explode: true,
                            isDeepObject: false)
        // We pass in empty parameters because they are encoded by URLQueryEncoder
        return .requestParameters(parameters: [:],
                                  encoding: queryEncoder)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("OpportunitiesControllerGetFormSchema").url
    }
}

extension OpportunitiesControllerGetFormSchema: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

