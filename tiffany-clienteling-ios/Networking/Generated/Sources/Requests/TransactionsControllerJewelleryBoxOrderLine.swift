/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get jewellery-box order-line by ECM id
struct TransactionsControllerJewelleryBoxOrderLine: TargetType {
    ///Salesforce Client Id
    let clientId: String
    ///The index of the page to query. Counting starts from 0
    let pageIndex: Int?
    ///The amount of result to receive in one query.
    let pageSize: Int?
    ///Sort object
    let sort: Sort?

    init(clientId: String, pageIndex: Int?, pageSize: Int?, sort: Sort?) {
        self.clientId = clientId
        self.pageIndex = pageIndex
        self.pageSize = pageSize
        self.sort = sort
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/transactions/v2/transactions/jewellery-box/{clientId}/order-line"
        let formatter = PathFormatter()
        let clientIdSafe = formatter.format(value: self.clientId)
        path = path.replacingOccurrences(of: "{clientId}", with: clientIdSafe)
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
        queryEncoder.encode(self.pageIndex,
                            forKey: "pageIndex",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.pageSize,
                            forKey: "pageSize",
                            explode: true,
                            isDeepObject: false)
        queryEncoder.encode(self.sort,
                            forKey: "sort",
                            explode: true,
                            isDeepObject: true)
        // We pass in empty parameters because they are encoded by URLQueryEncoder
        return .requestParameters(parameters: [:],
                                  encoding: queryEncoder)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("TransactionsControllerJewelleryBoxOrderLine").url
    }
}

extension TransactionsControllerJewelleryBoxOrderLine: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

