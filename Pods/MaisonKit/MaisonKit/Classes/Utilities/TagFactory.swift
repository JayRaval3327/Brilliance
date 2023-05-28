// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import StylableSwiftUI
import SwiftUI

/// A simple wrapper to allow creation tags with convenience.
/// Also allows a user to create their own tags.
public struct TagFactory: Identifiable {
    public let id: String

    /// The closure that will create the view that represents this tag
    public let makeView: () -> any View

    /// Creates a new `TagFactory`.
    /// - Parameters:
    ///   - id: The stable identity of the entity associated with this instance.
    ///   - makeView: The closure that will create the view that represents this tag
    public init<V: View>(id: String = UUID().uuidString,
                         makeView: @escaping () -> V) {
        self.id = id
        self.makeView = makeView
    }

    /// Creates a new `TagFactory` that will create a `Tag` with the given title and style.
    /// - Parameters:
    ///   - id: The stable identity of the entity associated with this instance.
    ///   - title: The title to use for this tag. This string should be localized and will be shown to the user.
    ///   - style: The style to use for this tag. Use one of the built-in `TagStyle`s or create your own.
    public init(id: String = UUID().uuidString,
                title: String,
                style: some TagStyle = .secondary) {
        self.id = id
        self.makeView = {
            Tag(title: title)
                .tagStyle(style)
        }
    }

    /// Creates a new `TagFactory` that will create a `Tag` with the given icon and style.
    /// - Parameters:
    ///   - id: The stable identity of the entity associated with this instance.
    ///   - icon: The name of the icon to use for this tag,
    ///   - style: The style to use for this tag. Use one of the built-in `TagStyle`s or create your own.
    public init(id: String = UUID().uuidString,
                icon: StylistIdentifier,
                style: some TagStyle = .primaryIcon) {
        self.id = id
        self.makeView = {
            Tag(icon: .styledImage(identifier: icon))
                .tagStyle(style)
        }
    }
}
