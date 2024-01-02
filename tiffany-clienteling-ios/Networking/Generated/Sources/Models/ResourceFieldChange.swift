/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ResourceFieldChange: Codable, Equatable {

    /// Value of the property to update
    enum ResourceFieldChangeValue: Codable, Equatable {
        case bool(Bool)
        case double(Double)
        case string(String)
        case stringArray([String])

        public init(from decoder: Decoder) throws {
            let container = try decoder.singleValueContainer()

            if let value = try? container.decode(Bool.self) {
                self = .bool(value)
                return
            }
            if let value = try? container.decode(Double.self) {
                self = .double(value)
                return
            }
            if let value = try? container.decode(String.self) {
                self = .string(value)
                return
            }
            if let value = try? container.decode([String].self) {
                self = .stringArray(value)
                return
            }

            throw DecodingError.typeMismatch(ResourceFieldChangeValue.self,
                                             DecodingError.Context(codingPath: container.codingPath,
                                                                   debugDescription: "Unable to decode item"))

        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .bool(let wrapped):
                    try wrapped.encode(to: encoder)
                case .double(let wrapped):
                    try wrapped.encode(to: encoder)
                case .string(let wrapped):
                    try wrapped.encode(to: encoder)
                case .stringArray(let wrapped):
                    try wrapped.encode(to: encoder)
            }
        }
    }

    /// ID of the field to update
    let fieldId: String
    /// Value of the property to update
    let value: ResourceFieldChangeValue?

    enum CodingKeys: String, CodingKey {
        case fieldId = "fieldId"
        case value = "value"
    }

    init(fieldId: String, value: ResourceFieldChangeValue? = nil) {
        self.fieldId = fieldId
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fieldId = try container.mkDecode(String.self, forKey: .fieldId)
        self.value = try container.mkDecodeIfPresent(ResourceFieldChangeValue.self, forKey: .value)
    }
}
