// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A representation of a user grant. These are used give users additional rights to functionality in MaisonKit.
public struct Grant {

    /// The grant value/identifier. This should be unique per grant.
    public let value: String
    /// The description of the grant. Usually just some text explaining what the grant does.
    public let description: String?

    /// Creates a new `Grant` with a given value and description.
    /// - Parameters:
    ///   - value: The grant value/identifier. This should be unique per grant.
    ///   - description: The description of the grant. Usually just some text explaining what the grant does.
    public init(_ value: String, description: String?) {
        self.value = value
        self.description = description
    }
}

extension Grant: ExpressibleByStringLiteral {

    /// Creates a new `Grant` with the given literal as a raw value
    /// - Parameter value: the literal value that this flag will use as a raw value
    public init(stringLiteral value: StringLiteralType) {
        self.value = value
        self.description = nil
    }
}

extension Grant: Codable { }

extension Grant: Hashable { }
