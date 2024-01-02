/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

/// A value representing a small set of information about the availability of a product
/// including a title for display and a hex value to use as an accent color.

struct ProductAvailabilityTag: Codable, Equatable {

    let colorHexValue: String
    let title: String
    /// The translation key used to display the translated availability status.
    let translationKey: String?

    enum CodingKeys: String, CodingKey {
        case colorHexValue = "colorHexValue"
        case title = "title"
        case translationKey = "translationKey"
    }

    init(colorHexValue: String, title: String, translationKey: String? = nil) {
        self.colorHexValue = colorHexValue
        self.title = title
        self.translationKey = translationKey
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.colorHexValue = try container.mkDecode(String.self, forKey: .colorHexValue)
        self.title = try container.mkDecode(String.self, forKey: .title)
        self.translationKey = try container.mkDecodeIfPresent(String.self, forKey: .translationKey)
    }
}
