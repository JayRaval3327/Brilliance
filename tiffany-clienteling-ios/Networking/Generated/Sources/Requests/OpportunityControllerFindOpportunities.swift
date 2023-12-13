/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get my opportunities.
/// @description Get my opportunities.
struct OpportunityControllerFindOpportunities: TargetType {
    ///Search Opportunity
    let text: String?
    ///Clientlist members sorting preferences. The following example will be translated to `sort[key]=name&sort[order]=asc`
    let sort: SortKeyValue?
    ///Filtering preferences. The following example will be translated to `filters[key]=value,value2...`
    /// 
    /// ```
    /// {
    ///   "key": ["value1", "value2", ...]
    /// }
    /// ```
    let filters: JSON?

    init(text: String?, sort: SortKeyValue?, filters: JSON?) {
        self.text = text
        self.sort = sort
        self.filters = filters
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        return "/client360/v2/opportunities"
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        // Formatting request parameters is tricky business because Moya (or Alamofire?) doesn't have the ability to format
        // each parameter individually. So we always format the value beforehand and then pass it into the url encoder
        let queryEncoder = URLQueryEncoder()
        queryEncoder.dateEncodingStrategy = .formatted(DateFormatter.iso8601Full)
        queryEncoder.encode(self.text,
                            forKey: "text",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.sort,
                            forKey: "sort",
                            explode: false,
                            isDeepObject: true)
        queryEncoder.encode(self.filters,
                            forKey: "filters",
                            explode: true,
                            isDeepObject: true)
        // We pass in empty parameters because they are encoded by URLQueryEncoder
        return .requestParameters(parameters: [:],
                                  encoding: queryEncoder)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("OpportunityControllerFindOpportunities").url
    }
}

extension OpportunityControllerFindOpportunities: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

