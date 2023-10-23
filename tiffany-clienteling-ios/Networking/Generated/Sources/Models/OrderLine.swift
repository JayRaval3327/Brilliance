/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct OrderLine: Codable, Equatable {

    let accommodationFee: String?
    let closingTransactionDate: String?
    let correspondenceCode: String?
    let correspondenceDesc: String?
    let creditType: String?
    let customerMessageStatus: String?
    let deliveryCode: String?
    let deliveryDesc: String?
    let derivedFromOrder: String?
    let derivedFromOrderLineKey: String?
    let discountLocal: Double?
    let discountPercentage: String?
    let discountUSD: Double?
    let engravingFee: String?
    let expectedCompletionDate: ISO8601DateTime?
    let extnPriceLocal: Double?
    let extnPriceUSD: Double?
    let groupDate: ISO8601DateTime?
    let groupName: String?
    let invoiceDate: ISO8601DateTime?
    let orderLineKey: String?
    let orderLineStatus: String?
    let orderNumber: String?
    let priorityCode: String?
    let priorityDescription: String?
    let productDepartment: String?
    let productDescription: String?
    let productImageURL: String?
    let quantity: Int?
    let repairCharge: String?
    let requestLine: String?
    let salesTax: String?
    let shipmentLine: String?
    let shippingFee: String?
    let sku: String?
    let statusDate: String?
    let transactionNumber: String?
    let unitPriceLocal: Double?
    let unitPriceUSD: Double?
    let valuationFee: String?

    enum CodingKeys: String, CodingKey {
        case accommodationFee = "accommodationFee"
        case closingTransactionDate = "closingTransactionDate"
        case correspondenceCode = "correspondenceCode"
        case correspondenceDesc = "correspondenceDesc"
        case creditType = "creditType"
        case customerMessageStatus = "customerMessageStatus"
        case deliveryCode = "deliveryCode"
        case deliveryDesc = "deliveryDesc"
        case derivedFromOrder = "derivedFromOrder"
        case derivedFromOrderLineKey = "derivedFromOrderLineKey"
        case discountLocal = "discountLocal"
        case discountPercentage = "discountPercentage"
        case discountUSD = "discountUSD"
        case engravingFee = "engravingFee"
        case expectedCompletionDate = "expectedCompletionDate"
        case extnPriceLocal = "extnPriceLocal"
        case extnPriceUSD = "extnPriceUSD"
        case groupDate = "groupDate"
        case groupName = "groupName"
        case invoiceDate = "invoiceDate"
        case orderLineKey = "orderLineKey"
        case orderLineStatus = "orderLineStatus"
        case orderNumber = "orderNumber"
        case priorityCode = "priorityCode"
        case priorityDescription = "priorityDescription"
        case productDepartment = "productDepartment"
        case productDescription = "productDescription"
        case productImageURL = "productImageURL"
        case quantity = "quantity"
        case repairCharge = "repairCharge"
        case requestLine = "requestLine"
        case salesTax = "salesTax"
        case shipmentLine = "shipmentLine"
        case shippingFee = "shippingFee"
        case sku = "sku"
        case statusDate = "statusDate"
        case transactionNumber = "transactionNumber"
        case unitPriceLocal = "unitPriceLocal"
        case unitPriceUSD = "unitPriceUSD"
        case valuationFee = "valuationFee"
    }

    init(accommodationFee: String? = nil, closingTransactionDate: String? = nil, correspondenceCode: String? = nil, correspondenceDesc: String? = nil, creditType: String? = nil, customerMessageStatus: String? = nil, deliveryCode: String? = nil, deliveryDesc: String? = nil, derivedFromOrder: String? = nil, derivedFromOrderLineKey: String? = nil, discountLocal: Double? = nil, discountPercentage: String? = nil, discountUSD: Double? = nil, engravingFee: String? = nil, expectedCompletionDate: ISO8601DateTime? = nil, extnPriceLocal: Double? = nil, extnPriceUSD: Double? = nil, groupDate: ISO8601DateTime? = nil, groupName: String? = nil, invoiceDate: ISO8601DateTime? = nil, orderLineKey: String? = nil, orderLineStatus: String? = nil, orderNumber: String? = nil, priorityCode: String? = nil, priorityDescription: String? = nil, productDepartment: String? = nil, productDescription: String? = nil, productImageURL: String? = nil, quantity: Int? = nil, repairCharge: String? = nil, requestLine: String? = nil, salesTax: String? = nil, shipmentLine: String? = nil, shippingFee: String? = nil, sku: String? = nil, statusDate: String? = nil, transactionNumber: String? = nil, unitPriceLocal: Double? = nil, unitPriceUSD: Double? = nil, valuationFee: String? = nil) {
        self.accommodationFee = accommodationFee
        self.closingTransactionDate = closingTransactionDate
        self.correspondenceCode = correspondenceCode
        self.correspondenceDesc = correspondenceDesc
        self.creditType = creditType
        self.customerMessageStatus = customerMessageStatus
        self.deliveryCode = deliveryCode
        self.deliveryDesc = deliveryDesc
        self.derivedFromOrder = derivedFromOrder
        self.derivedFromOrderLineKey = derivedFromOrderLineKey
        self.discountLocal = discountLocal
        self.discountPercentage = discountPercentage
        self.discountUSD = discountUSD
        self.engravingFee = engravingFee
        self.expectedCompletionDate = expectedCompletionDate
        self.extnPriceLocal = extnPriceLocal
        self.extnPriceUSD = extnPriceUSD
        self.groupDate = groupDate
        self.groupName = groupName
        self.invoiceDate = invoiceDate
        self.orderLineKey = orderLineKey
        self.orderLineStatus = orderLineStatus
        self.orderNumber = orderNumber
        self.priorityCode = priorityCode
        self.priorityDescription = priorityDescription
        self.productDepartment = productDepartment
        self.productDescription = productDescription
        self.productImageURL = productImageURL
        self.quantity = quantity
        self.repairCharge = repairCharge
        self.requestLine = requestLine
        self.salesTax = salesTax
        self.shipmentLine = shipmentLine
        self.shippingFee = shippingFee
        self.sku = sku
        self.statusDate = statusDate
        self.transactionNumber = transactionNumber
        self.unitPriceLocal = unitPriceLocal
        self.unitPriceUSD = unitPriceUSD
        self.valuationFee = valuationFee
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accommodationFee = try container.mkDecodeIfPresent(String.self, forKey: .accommodationFee)
        self.closingTransactionDate = try container.mkDecodeIfPresent(String.self, forKey: .closingTransactionDate)
        self.correspondenceCode = try container.mkDecodeIfPresent(String.self, forKey: .correspondenceCode)
        self.correspondenceDesc = try container.mkDecodeIfPresent(String.self, forKey: .correspondenceDesc)
        self.creditType = try container.mkDecodeIfPresent(String.self, forKey: .creditType)
        self.customerMessageStatus = try container.mkDecodeIfPresent(String.self, forKey: .customerMessageStatus)
        self.deliveryCode = try container.mkDecodeIfPresent(String.self, forKey: .deliveryCode)
        self.deliveryDesc = try container.mkDecodeIfPresent(String.self, forKey: .deliveryDesc)
        self.derivedFromOrder = try container.mkDecodeIfPresent(String.self, forKey: .derivedFromOrder)
        self.derivedFromOrderLineKey = try container.mkDecodeIfPresent(String.self, forKey: .derivedFromOrderLineKey)
        self.discountLocal = try container.mkDecodeIfPresent(Double.self, forKey: .discountLocal)
        self.discountPercentage = try container.mkDecodeIfPresent(String.self, forKey: .discountPercentage)
        self.discountUSD = try container.mkDecodeIfPresent(Double.self, forKey: .discountUSD)
        self.engravingFee = try container.mkDecodeIfPresent(String.self, forKey: .engravingFee)
        self.expectedCompletionDate = try container.mkDecodeIfPresent(ISO8601DateTime.self, forKey: .expectedCompletionDate)
        self.extnPriceLocal = try container.mkDecodeIfPresent(Double.self, forKey: .extnPriceLocal)
        self.extnPriceUSD = try container.mkDecodeIfPresent(Double.self, forKey: .extnPriceUSD)
        self.groupDate = try container.mkDecodeIfPresent(ISO8601DateTime.self, forKey: .groupDate)
        self.groupName = try container.mkDecodeIfPresent(String.self, forKey: .groupName)
        self.invoiceDate = try container.mkDecodeIfPresent(ISO8601DateTime.self, forKey: .invoiceDate)
        self.orderLineKey = try container.mkDecodeIfPresent(String.self, forKey: .orderLineKey)
        self.orderLineStatus = try container.mkDecodeIfPresent(String.self, forKey: .orderLineStatus)
        self.orderNumber = try container.mkDecodeIfPresent(String.self, forKey: .orderNumber)
        self.priorityCode = try container.mkDecodeIfPresent(String.self, forKey: .priorityCode)
        self.priorityDescription = try container.mkDecodeIfPresent(String.self, forKey: .priorityDescription)
        self.productDepartment = try container.mkDecodeIfPresent(String.self, forKey: .productDepartment)
        self.productDescription = try container.mkDecodeIfPresent(String.self, forKey: .productDescription)
        self.productImageURL = try container.mkDecodeIfPresent(String.self, forKey: .productImageURL)
        self.quantity = try container.mkDecodeIfPresent(Int.self, forKey: .quantity)
        self.repairCharge = try container.mkDecodeIfPresent(String.self, forKey: .repairCharge)
        self.requestLine = try container.mkDecodeIfPresent(String.self, forKey: .requestLine)
        self.salesTax = try container.mkDecodeIfPresent(String.self, forKey: .salesTax)
        self.shipmentLine = try container.mkDecodeIfPresent(String.self, forKey: .shipmentLine)
        self.shippingFee = try container.mkDecodeIfPresent(String.self, forKey: .shippingFee)
        self.sku = try container.mkDecodeIfPresent(String.self, forKey: .sku)
        self.statusDate = try container.mkDecodeIfPresent(String.self, forKey: .statusDate)
        self.transactionNumber = try container.mkDecodeIfPresent(String.self, forKey: .transactionNumber)
        self.unitPriceLocal = try container.mkDecodeIfPresent(Double.self, forKey: .unitPriceLocal)
        self.unitPriceUSD = try container.mkDecodeIfPresent(Double.self, forKey: .unitPriceUSD)
        self.valuationFee = try container.mkDecodeIfPresent(String.self, forKey: .valuationFee)
    }
}
