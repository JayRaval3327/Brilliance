/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Update some preferences fields.
/// @description Update some preferences fields.
struct PreferencesControllerUpdateClient: TargetType {
    ///The ID of the recordType
    let recordTypeId: String
    ///The ID of the preference
    let preferenceId: String
    ///Will only validate client changes if set to true (and not save data in CRM).
    let validationOnly: Bool?
    ///Id of the form page to validate. This parameter is to use with validateOnly.
    let pageId: Int?
    ///The returned content's expected language. 
    /// The format is defined by RFC-4646: https://tools.ietf.org/html/rfc4646
    /// If the server is unable to honour this language it will return the content in the default language.
    let acceptLanguage: String?
    let contentType: String
    let patchOrPostClient: [ResourceFieldChange]

    init(recordTypeId: String, preferenceId: String, validationOnly: Bool?, pageId: Int?, acceptLanguage: String?, contentType: String = "application/json", patchOrPostClient: [ResourceFieldChange]) {
        self.recordTypeId = recordTypeId
        self.preferenceId = preferenceId
        self.validationOnly = validationOnly
        self.pageId = pageId
        self.acceptLanguage = acceptLanguage
        self.contentType = contentType
        self.patchOrPostClient = patchOrPostClient
    }

    var headers: [String: String]? {
        return [
            "Accept-Language": self.acceptLanguage,"Content-Type": self.contentType
        ].compactMapValues { $0 }
    }

    var path: String {
        var path = "/clients/v1/preferences/{recordTypeId}/{preferenceId}"
        let formatter = PathFormatter()
        let recordTypeIdSafe = formatter.format(value: self.recordTypeId)
        path = path.replacingOccurrences(of: "{recordTypeId}", with: recordTypeIdSafe)
        let preferenceIdSafe = formatter.format(value: self.preferenceId)
        path = path.replacingOccurrences(of: "{preferenceId}", with: preferenceIdSafe)
        return path
    }

    var method: Moya.Method {
        return .patch
    }

    var task: Task {
        // Formatting request parameters is tricky business because Moya (or Alamofire?) doesn't have the ability to format
        // each parameter individually. So we always format the value beforehand and then pass it into the url encoder
        let queryEncoder = URLQueryEncoder()
        queryEncoder.dateEncodingStrategy = .formatted(DateFormatter.iso8601Full)
        queryEncoder.encode(self.validationOnly,
                            forKey: "validationOnly",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.pageId,
                            forKey: "pageId",
                            explode: true,
                            isDeepObject: false)
        if let bodyData = try? JSONEncoder.withISO8601Date.encode(self.patchOrPostClient) {
            return .requestCompositeData(bodyData: bodyData,
                                         urlParameters: queryEncoder.queryItems.toDictionary(),
                                         parameterEncoding: URLEncoding.maisonKitDefault)
        } else {
            print("An error occurred attempting to encode body data for PreferencesControllerUpdateClient")
            // We pass in empty parameters because they are encoded by URLQueryEncoder
            return .requestParameters(parameters: [:],
                                      encoding: queryEncoder)
        }
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("PreferencesControllerUpdateClient").url
    }
}

extension PreferencesControllerUpdateClient: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

