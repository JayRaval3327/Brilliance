/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

enum FormFieldOperationCondition: Codable, Equatable {
    indirect case formFieldAndOperator(FormFieldAndOperator)
    indirect case formFieldNotOperator(FormFieldNotOperator)
    indirect case formFieldOrOperator(FormFieldOrOperator)
    case formFieldTestOperator(FormFieldTestOperator)

    enum CodingKeys: String, CodingKey {
        case _operator = "operator"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: ._operator)
        switch discriminator {
            case "and":
                self = try .formFieldAndOperator(FormFieldAndOperator(from: decoder))
            case "not":
                self = try .formFieldNotOperator(FormFieldNotOperator(from: decoder))
            case "or":
                self = try .formFieldOrOperator(FormFieldOrOperator(from: decoder))
            case "test":
                self = try .formFieldTestOperator(FormFieldTestOperator(from: decoder))
            default:
                throw DecodingError.typeMismatch(FormFieldOperationCondition.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .formFieldAndOperator(let wrapped):
                try wrapped.encode(to: encoder)
            case .formFieldNotOperator(let wrapped):
                try wrapped.encode(to: encoder)
            case .formFieldOrOperator(let wrapped):
                try wrapped.encode(to: encoder)
            case .formFieldTestOperator(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
