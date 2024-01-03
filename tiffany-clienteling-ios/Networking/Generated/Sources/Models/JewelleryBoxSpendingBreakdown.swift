/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct JewelleryBoxSpendingBreakdown: Codable, Equatable {

    enum JewelleryBoxSpendingBreakdownSpendingBreakdown: Codable, Equatable {
        case breakdownListStat(BreakdownListStat)
        case breakdownMultiValueCircular(BreakdownMultiValueCircular)

        enum CodingKeys: String, CodingKey {
            case type = "type"
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let discriminator = try container.decode(String.self, forKey: .type)
            switch discriminator {
                case "listStat":
                    self = try .breakdownListStat(BreakdownListStat(from: decoder))
                case "multiValueCircular":
                    self = try .breakdownMultiValueCircular(BreakdownMultiValueCircular(from: decoder))
                default:
                    throw DecodingError.typeMismatch(JewelleryBoxSpendingBreakdownSpendingBreakdown.self, 
                                                        DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
                }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .breakdownListStat(let wrapped):
                    try wrapped.encode(to: encoder)
                case .breakdownMultiValueCircular(let wrapped):
                    try wrapped.encode(to: encoder)
            }
        }
    }

    /// User ECM Id
    let ecmId: String?
    let spendingBreakdown: [JewelleryBoxSpendingBreakdownSpendingBreakdown]?

    enum CodingKeys: String, CodingKey {
        case ecmId = "ecmId"
        case spendingBreakdown = "spendingBreakdown"
    }

    init(ecmId: String? = nil, spendingBreakdown: [JewelleryBoxSpendingBreakdownSpendingBreakdown]? = nil) {
        self.ecmId = ecmId
        self.spendingBreakdown = spendingBreakdown
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.ecmId = try container.mkDecodeIfPresent(String.self, forKey: .ecmId)
        self.spendingBreakdown = try container.mkDecodeIfPresent([JewelleryBoxSpendingBreakdownSpendingBreakdown].self, forKey: .spendingBreakdown)
    }
}
