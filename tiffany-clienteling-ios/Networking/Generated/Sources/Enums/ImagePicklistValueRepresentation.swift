/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Graphical representation that could be an image URL, an icon name or a hexadecimal code
enum ImagePicklistValueRepresentation: Codable, Equatable {
    case imagePicklistValueHexCode(ImagePicklistValueHexCode)
    case imagePicklistValueIcon(ImagePicklistValueIcon)
    case imagePicklistValueImageURL(ImagePicklistValueImageURL)

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .type)
        switch discriminator {
            case "hexCode":
                self = try .imagePicklistValueHexCode(ImagePicklistValueHexCode(from: decoder))
            case "icon":
                self = try .imagePicklistValueIcon(ImagePicklistValueIcon(from: decoder))
            case "imageURL":
                self = try .imagePicklistValueImageURL(ImagePicklistValueImageURL(from: decoder))
            default:
                throw DecodingError.typeMismatch(ImagePicklistValueRepresentation.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .imagePicklistValueHexCode(let wrapped):
                try wrapped.encode(to: encoder)
            case .imagePicklistValueIcon(let wrapped):
                try wrapped.encode(to: encoder)
            case .imagePicklistValueImageURL(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
