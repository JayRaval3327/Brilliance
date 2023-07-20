/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct Dependencies: Codable, Equatable {

    let dependOn: String?
    let dependenciesValues: [String: [String]]?
    let name: String
    let type: String

    enum CodingKeys: String, CodingKey {
        case dependOn = "DependOn"
        case dependenciesValues = "DependenciesValues"
        case name = "name"
        case type = "type"
    }

    init(dependOn: String? = nil, dependenciesValues: [String: [String]]? = nil, name: String, type: String) {
        self.dependOn = dependOn
        self.dependenciesValues = dependenciesValues
        self.name = name
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dependOn = try container.mkDecodeIfPresent(String.self, forKey: .dependOn)
        self.dependenciesValues = try container.mkDecodeIfPresent([String: [String]].self, forKey: .dependenciesValues)
        self.name = try container.mkDecode(String.self, forKey: .name)
        self.type = try container.mkDecode(String.self, forKey: .type)
    }
}
