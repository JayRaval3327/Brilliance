/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormSchemaFieldValidation: Codable, Equatable {

    /// Represent a validation object (could be a regular expression, a URL representing a remote endpoint or a range for example)
    enum FormSchemaFieldValidationValidator: Codable, Equatable {
        case formValidationRegex(FormValidationRegex)

        enum CodingKeys: String, CodingKey {
            case type = "type"
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let discriminator = try container.decode(String.self, forKey: .type)
            switch discriminator {
                case "regex":
                    self = try .formValidationRegex(FormValidationRegex(from: decoder))
                default:
                    throw DecodingError.typeMismatch(FormSchemaFieldValidationValidator.self, 
                                                        DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
                }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .formValidationRegex(let wrapped):
                    try wrapped.encode(to: encoder)
            }
        }
    }

    /// Translation key representing the validation error/warning message to use for frontend validation
    let translationKey: String?
    let type: RecordUpdateOrCreationIssueEnum?
    /// Represent a validation object (could be a regular expression, a URL representing a remote endpoint or a range for example)
    let validator: FormValidationRegex

    enum CodingKeys: String, CodingKey {
        case translationKey = "translationKey"
        case type = "type"
        case validator = "validator"
    }

    init(translationKey: String? = nil, type: RecordUpdateOrCreationIssueEnum? = nil, validator: FormValidationRegex) {
        self.translationKey = translationKey
        self.type = type
        self.validator = validator
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.translationKey = try container.mkDecodeIfPresent(String.self, forKey: .translationKey)
        self.type = try container.mkDecodeIfPresent(RecordUpdateOrCreationIssueEnum.self, forKey: .type)
        self.validator = try container.mkDecode(FormValidationRegex.self, forKey: .validator)
    }
}
