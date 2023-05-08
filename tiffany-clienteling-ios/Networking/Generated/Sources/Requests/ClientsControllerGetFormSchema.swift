/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get the client form schema.
/// @description Get the client form schema.
struct ClientsControllerGetFormSchema: TargetType {
    ///CRM field name used to populated the corresponding form field.
    let cRMFieldName: String?
    ///Value used to search for clients. It will be populated in a form field.
    let searchValue: String?

    init(cRMFieldName: String?, searchValue: String?) {
        self.cRMFieldName = cRMFieldName
        self.searchValue = searchValue
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        return "/clients/v1/clients/forms/schema"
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
        return Server.selectedServerForOperationName("ClientsControllerGetFormSchema").url
    }
}

extension ClientsControllerGetFormSchema: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

