/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct TranslationPluralValueItem: Codable, Equatable {

    let few: String?
    let many: String?
    let one: String?
    /// The default value
    let other: String
    let two: String?
    let zero: String?

    enum CodingKeys: String, CodingKey {
        case few = "few"
        case many = "many"
        case one = "one"
        case other = "other"
        case two = "two"
        case zero = "zero"
    }

    init(few: String? = nil, many: String? = nil, one: String? = nil, other: String, two: String? = nil, zero: String? = nil) {
        self.few = few
        self.many = many
        self.one = one
        self.other = other
        self.two = two
        self.zero = zero
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.few = try container.mkDecodeIfPresent(String.self, forKey: .few)
        self.many = try container.mkDecodeIfPresent(String.self, forKey: .many)
        self.one = try container.mkDecodeIfPresent(String.self, forKey: .one)
        self.other = try container.mkDecode(String.self, forKey: .other)
        self.two = try container.mkDecodeIfPresent(String.self, forKey: .two)
        self.zero = try container.mkDecodeIfPresent(String.self, forKey: .zero)
    }
}
