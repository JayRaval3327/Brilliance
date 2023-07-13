/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

enum FormFieldAction: Codable, Equatable {
    case formFieldDisableAction(FormFieldDisableAction)
    case formFieldHideAction(FormFieldHideAction)
    case formFieldReloadAction(FormFieldReloadAction)

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .type)
        switch discriminator {
            case "disable":
                self = try .formFieldDisableAction(FormFieldDisableAction(from: decoder))
            case "hide":
                self = try .formFieldHideAction(FormFieldHideAction(from: decoder))
            case "reload":
                self = try .formFieldReloadAction(FormFieldReloadAction(from: decoder))
            default:
                throw DecodingError.typeMismatch(FormFieldAction.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .formFieldDisableAction(let wrapped):
                try wrapped.encode(to: encoder)
            case .formFieldHideAction(let wrapped):
                try wrapped.encode(to: encoder)
            case .formFieldReloadAction(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
