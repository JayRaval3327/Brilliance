/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get searched members
/// @description Get searched members
struct ClientListsControllerGetSraechedMembers: TargetType {
    ///The Id of the clientlist
    let clientlistId: String
    ///The search value
    let searchValue: String

    init(clientlistId: String, searchValue: String) {
        self.clientlistId = clientlistId
        self.searchValue = searchValue
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/clientlists/v1/lists/clients/{clientlistId}/searchmembers"
        let formatter = PathFormatter()
        let clientlistIdSafe = formatter.format(value: self.clientlistId)
        path = path.replacingOccurrences(of: "{clientlistId}", with: clientlistIdSafe)
        return path
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        // Formatting request parameters is tricky business because Moya (or Alamofire?) doesn't have the ability to format
        // each parameter individually. So we always format the value beforehand and then pass it into the url encoder
        let queryEncoder = URLQueryEncoder()
        queryEncoder.dateEncodingStrategy = .formatted(DateFormatter.iso8601Full)
        queryEncoder.encode(self.searchValue,
                            forKey: "searchValue",
                            explode: true,
                            isDeepObject: false)
        // We pass in empty parameters because they are encoded by URLQueryEncoder
        return .requestParameters(parameters: [:],
                                  encoding: queryEncoder)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("ClientListsControllerGetSraechedMembers").url
    }
}

extension ClientListsControllerGetSraechedMembers: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

