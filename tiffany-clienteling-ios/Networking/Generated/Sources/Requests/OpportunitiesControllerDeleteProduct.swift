/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Delete an opportunity product.
/// @description Delete an opportunity product.
struct OpportunitiesControllerDeleteProduct: TargetType {
    ///The ID of the opportunity
    let opportunityId: String
    ///The opportunity line item ids to delete
    let ids: [String]

    init(opportunityId: String, ids: [String]) {
        self.opportunityId = opportunityId
        self.ids = ids
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/client360/v2/opportunities/{opportunityId}/products"
        let formatter = PathFormatter()
        let opportunityIdSafe = formatter.format(value: self.opportunityId)
        path = path.replacingOccurrences(of: "{opportunityId}", with: opportunityIdSafe)
        return path
    }

    var method: Moya.Method {
        return .delete
    }

    var task: Task {
        // Formatting request parameters is tricky business because Moya (or Alamofire?) doesn't have the ability to format
        // each parameter individually. So we always format the value beforehand and then pass it into the url encoder
        let queryEncoder = URLQueryEncoder()
        queryEncoder.dateEncodingStrategy = .formatted(DateFormatter.iso8601Full)
        queryEncoder.encode(self.ids,
                            forKey: "ids",
                            explode: true,
                            isDeepObject: false)
        // We pass in empty parameters because they are encoded by URLQueryEncoder
        return .requestParameters(parameters: [:],
                                  encoding: queryEncoder)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("OpportunitiesControllerDeleteProduct").url
    }
}

extension OpportunitiesControllerDeleteProduct: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

