/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormFieldTestOperator: Codable, Equatable {

    enum FormFieldTestOperatorOperator: String, Codable, Equatable, CaseIterable {
        case test = "test"
    }

    enum FormFieldTestOperatorTest: Codable, Equatable {
        case formFieldConditionTestEmpty(FormFieldConditionTestEmpty)
        case formFieldConditionTestHasChanged(FormFieldConditionTestHasChanged)
        case formFieldConditionTestMatchBooleanValue(FormFieldConditionTestMatchBooleanValue)
        case formFieldConditionTestMatchStringValues(FormFieldConditionTestMatchStringValues)

        enum CodingKeys: String, CodingKey {
            case type = "type"
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let discriminator = try container.decode(String.self, forKey: .type)
            switch discriminator {
                case "empty":
                    self = try .formFieldConditionTestEmpty(FormFieldConditionTestEmpty(from: decoder))
                case "hasChanged":
                    self = try .formFieldConditionTestHasChanged(FormFieldConditionTestHasChanged(from: decoder))
                case "matchBoolean":
                    self = try .formFieldConditionTestMatchBooleanValue(FormFieldConditionTestMatchBooleanValue(from: decoder))
                case "matchStrings":
                    self = try .formFieldConditionTestMatchStringValues(FormFieldConditionTestMatchStringValues(from: decoder))
                default:
                    throw DecodingError.typeMismatch(FormFieldTestOperatorTest.self, 
                                                        DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
                }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .formFieldConditionTestEmpty(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldConditionTestHasChanged(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldConditionTestMatchBooleanValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldConditionTestMatchStringValues(let wrapped):
                    try wrapped.encode(to: encoder)
            }
        }
    }

    let _operator: FormFieldTestOperatorOperator
    /// The ID of the field on which the condition will be applied
    let target: String
    let test: FormFieldTestOperatorTest

    enum CodingKeys: String, CodingKey {
        case _operator = "operator"
        case target = "target"
        case test = "test"
    }

    init(_operator: FormFieldTestOperatorOperator, target: String, test: FormFieldTestOperatorTest) {
        self._operator = _operator
        self.target = target
        self.test = test
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self._operator = try container.mkDecode(FormFieldTestOperatorOperator.self, forKey: ._operator)
        self.target = try container.mkDecode(String.self, forKey: .target)
        self.test = try container.mkDecode(FormFieldTestOperatorTest.self, forKey: .test)
    }
}
