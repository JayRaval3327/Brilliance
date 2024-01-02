/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ObjectFields: Codable, Equatable {

    let dependencies: Dependencies?
    let label: String?
    let options: Options?
    let placeholder: String?
    let type: String
    let value: String?
    let values: [String]?

    enum CodingKeys: String, CodingKey {
        case dependencies = "dependencies"
        case label = "label"
        case options = "options"
        case placeholder = "placeholder"
        case type = "type"
        case value = "value"
        case values = "values"
    }

    init(dependencies: Dependencies? = nil, label: String? = nil, options: Options? = nil, placeholder: String? = nil, type: String, value: String? = nil, values: [String]? = nil) {
        self.dependencies = dependencies
        self.label = label
        self.options = options
        self.placeholder = placeholder
        self.type = type
        self.value = value
        self.values = values
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dependencies = try container.mkDecodeIfPresent(Dependencies.self, forKey: .dependencies)
        self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
        self.options = try container.mkDecodeIfPresent(Options.self, forKey: .options)
        self.placeholder = try container.mkDecodeIfPresent(String.self, forKey: .placeholder)
        self.type = try container.mkDecode(String.self, forKey: .type)
        self.value = try container.mkDecodeIfPresent(String.self, forKey: .value)
        self.values = try container.mkDecodeIfPresent([String].self, forKey: .values)
    }
}
