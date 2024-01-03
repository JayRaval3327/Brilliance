/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormFieldSinglePicklistValue: Codable, Equatable {

    enum FormFieldSinglePicklistValueType: String, Codable, Equatable, CaseIterable {
        case singlePicklist = "singlePicklist"
    }

    enum FormFieldSinglePicklistValuePicklistOptions: Codable, Equatable {
        case picklistImageOptions(PicklistImageOptions)
        case picklistTextOptions(PicklistTextOptions)

        enum CodingKeys: String, CodingKey {
            case type = "type"
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let discriminator = try container.decode(String.self, forKey: .type)
            switch discriminator {
                case "image":
                    self = try .picklistImageOptions(PicklistImageOptions(from: decoder))
                case "text":
                    self = try .picklistTextOptions(PicklistTextOptions(from: decoder))
                default:
                    throw DecodingError.typeMismatch(FormFieldSinglePicklistValuePicklistOptions.self, 
                                                        DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
                }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .picklistImageOptions(let wrapped):
                    try wrapped.encode(to: encoder)
                case .picklistTextOptions(let wrapped):
                    try wrapped.encode(to: encoder)
            }
        }
    }

    let picklistOptions: FormFieldSinglePicklistValuePicklistOptions
    let type: FormFieldSinglePicklistValueType
    let value: String?

    enum CodingKeys: String, CodingKey {
        case picklistOptions = "picklistOptions"
        case type = "type"
        case value = "value"
    }

    init(picklistOptions: FormFieldSinglePicklistValuePicklistOptions, type: FormFieldSinglePicklistValueType, value: String? = nil) {
        self.picklistOptions = picklistOptions
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.picklistOptions = try container.mkDecode(FormFieldSinglePicklistValuePicklistOptions.self, forKey: .picklistOptions)
        self.type = try container.mkDecode(FormFieldSinglePicklistValueType.self, forKey: .type)
        self.value = try container.mkDecodeIfPresent(String.self, forKey: .value)
    }
}
