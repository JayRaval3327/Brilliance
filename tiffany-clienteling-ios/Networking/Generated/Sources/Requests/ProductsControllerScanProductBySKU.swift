/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Moya

/// @summary Get the product by its SKU
/// @description Get the product by its SKU
struct ProductsControllerScanProductBySKU: TargetType {
    ///The product SKU to get details of
    let sku: String
    ///Opportunity ID
    let opportunityId: String?

    init(sku: String, opportunityId: String?) {
        self.sku = sku
        self.opportunityId = opportunityId
    }

    var headers: [String: String]? {
        return nil
    }

    var path: String {
        var path = "/client360/v1/products/{sku}"
        let formatter = PathFormatter()
        let skuSafe = formatter.format(value: self.sku)
        path = path.replacingOccurrences(of: "{sku}", with: skuSafe)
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
        queryEncoder.encode(self.opportunityId,
                            forKey: "opportunityId",
                            explode: true,
                            isDeepObject: false)
        // We pass in empty parameters because they are encoded by URLQueryEncoder
        return .requestParameters(parameters: [:],
                                  encoding: queryEncoder)
    }

    var baseURL: URL {
        return Server.selectedServerForOperationName("ProductsControllerScanProductBySKU").url
    }
}

extension ProductsControllerScanProductBySKU: AccessTokenAuthorizable {
    var authorizationType: AuthorizationType? {
        return .bearer
    }
}

