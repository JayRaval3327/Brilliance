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

    init(sku: String) {
        self.sku = sku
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
        return .requestPlain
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

