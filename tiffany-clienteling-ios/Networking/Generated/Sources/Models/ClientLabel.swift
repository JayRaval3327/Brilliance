/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientLabel: Codable, Equatable {

    /// Indicates the category/level of the label (tag)
    enum ClientLabelType: String, Codable, Equatable, CaseIterable {
        case primary = "primary"
        case secondary = "secondary"
        case tertiary = "tertiary"
        case quarternary = "quarternary"
    }

    /// The translation key of the label that should be displayed
    let translationKey: String
    /// Indicates the category/level of the label (tag)
    let type: ClientLabelType
    /// The display value of the label. This field is now deprecated and you should use the `translationKey` provided to get the exact value in the current language of the user, and display it in the app.
    let value: String

    enum CodingKeys: String, CodingKey {
        case translationKey = "translationKey"
        case type = "type"
        case value = "value"
    }

    init(translationKey: String, type: ClientLabelType, value: String) {
        self.translationKey = translationKey
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.translationKey = try container.mkDecode(String.self, forKey: .translationKey)
        self.type = try container.mkDecode(ClientLabelType.self, forKey: .type)
        self.value = try container.mkDecode(String.self, forKey: .value)
    }
}
