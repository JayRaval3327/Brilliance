/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary create a client.
/// @description create a client.
struct ClientsControllerCreateClient: TargetType {
    ///Will only validate client changes if set to true (and not save data in CRM).
    let validationOnly: Bool?
    ///Id of the form page to validate. This parameter is to use with validateOnly.
    let pageId: Double?
    let patchOrPostClient: [ClientChanges]

    init(validationOnly: Bool?, pageId: Double?, patchOrPostClient: [ClientChanges]) {
        self.validationOnly = validationOnly
        self.pageId = pageId
        self.patchOrPostClient = patchOrPostClient
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        return "/clients/v1/clients"
    }

    var method: Moya.Method {
        return .post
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
                                         urlParameters: queryEncoder.queryItems.toDictionary())
        } else {
            print("An error occurred attempting to encode body data for ClientsControllerCreateClient")
            // We pass in empty parameters because they are encoded by URLQueryEncoder
            return .requestParameters(parameters: [:],
                                      encoding: queryEncoder)
        }
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("ClientsControllerCreateClient").url
    }
}

extension ClientsControllerCreateClient: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

