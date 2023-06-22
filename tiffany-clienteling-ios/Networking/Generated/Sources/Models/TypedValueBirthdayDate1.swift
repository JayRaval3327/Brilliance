/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct TypedValueBirthdayDate1: Codable, Equatable {

    enum TypedValueBirthdayDate1Type: String, Codable, Equatable, CaseIterable {
        case birthdayDate = "birthdayDate"
    }

    let apiName: String
    let copyable: Bool?
    let translationKey: String?
    let type: TypedValueBirthdayDate1Type
    /// Birthday date that matches the ISO date standard but the year is optional ("yyyy-MM-dd" or "MM-dd")
    let value: String?

    enum CodingKeys: String, CodingKey {
        case apiName = "apiName"
        case copyable = "copyable"
        case translationKey = "translationKey"
        case type = "type"
        case value = "value"
    }

    init(apiName: String, copyable: Bool? = nil, translationKey: String? = nil, type: TypedValueBirthdayDate1Type, value: String? = nil) {
        self.apiName = apiName
        self.copyable = copyable
        self.translationKey = translationKey
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.apiName = try container.mkDecode(String.self, forKey: .apiName)
        self.copyable = try container.mkDecodeIfPresent(Bool.self, forKey: .copyable)
        self.translationKey = try container.mkDecodeIfPresent(String.self, forKey: .translationKey)
        self.type = try container.mkDecode(TypedValueBirthdayDate1Type.self, forKey: .type)
        self.value = try container.mkDecodeIfPresent(String.self, forKey: .value)
    }
}
