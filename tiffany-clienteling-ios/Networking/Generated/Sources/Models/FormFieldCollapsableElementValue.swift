/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormFieldCollapsableElementValue: Codable, Equatable {

    enum FormFieldCollapsableElementValueType: String, Codable, Equatable, CaseIterable {
        case collapsableElement = "collapsableElement"
    }

    /// Text to display
    let content: String
    let type: FormFieldCollapsableElementValueType
    /// Specific value to send back when creating/updating a resource
    let value: String?

    enum CodingKeys: String, CodingKey {
        case content = "content"
        case type = "type"
        case value = "value"
    }

    init(content: String, type: FormFieldCollapsableElementValueType, value: String? = nil) {
        self.content = content
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.content = try container.mkDecode(String.self, forKey: .content)
        self.type = try container.mkDecode(FormFieldCollapsableElementValueType.self, forKey: .type)
        self.value = try container.mkDecodeIfPresent(String.self, forKey: .value)
    }
}
