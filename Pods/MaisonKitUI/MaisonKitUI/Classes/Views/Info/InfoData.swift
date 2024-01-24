// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A value to use to create `Info` views. 
public struct InfoData: Identifiable {

    /// The available types of styles for Info - either label or image.
    /// Using a `label` `Style` will create an `info-label` component.
    /// Using a `image` `Style` will result in an `info` component being created.
    public enum Style {
        /// A label style - this will show the associated value as the label for the value
        case label(String)
        /// An icon style - this will show the associated value as an icon label for the value
        case icon(ImageSource)
    }

    /// The identifier for this data object.
    public let id: String
    /// The style for the info label to show. Depending on the value passed in here, the info component that is displayed will either be an `info` group or `info-label` group.
    public let style: Style?
    /// The value to display next to the label/icon.
    public let value: String
    /// A variant to be applied to the info component.
    public let variant: InfoVariant?

    /// Creates a new `InfoData` value.
    /// - Parameters:
    ///   - id: The identifier for this value. This is used to be able to enumerate through InfoData values in an array in SwiftUI. Defaults to `UUID().uuidString`.
    ///   - style: The style for the info label to show. 
    ///   Depending on the value passed in here, the info component that is displayed will either be an `info` group or `info-label` group.
    ///   - value: The value to display next to the label/icon.
    ///   - variant: A variant to be applied to the info component.
    public init(id: String = UUID().uuidString,
                style: Style,
                value: String,
                variant: InfoVariant? = nil) {
        self.id = id
        self.style = style
        self.value = value
        self.variant = variant
    }

    /// Creates a new `InfoData` value with a label. Using this initialiser will most likely lead to an `Info` view whose stylable group is `info-label`.
    /// - Parameters:
    ///   - id: The identifier for this value. This is used to be able to enumerate through InfoData values in an array in SwiftUI. Defaults to `UUID().uuidString`.
    ///   - label: The text value to show as a label for the `Info` view.
    ///   - value: The value to display next to the label.
    ///   - variant: A variant to be applied to the info component.
    public init(id: String = UUID().uuidString,
                label: String,
                value: String,
                variant: InfoVariant? = nil) {
        self.id = id
        self.style = .label(label)
        self.value = value
        self.variant = variant
    }

    /// Creates a new `InfoData` value with a label. Using this initialiser will most likely lead to an `Info` view whose stylable group is `info`.
    /// - Parameters:
    ///   - id: The identifier for this value. This is used to be able to enumerate through InfoData values in an array in SwiftUI. Defaults to `UUID().uuidString`.
    ///   - icon: The icon to show as a label for the `Info` view.
    ///   - value: The value to display next to the icon.
    ///   - variant: A variant to be applied to the info component.
    public init(id: String = UUID().uuidString,
                icon: ImageSource,
                value: String,
                variant: InfoVariant? = nil) {
        self.id = id
        self.style = .icon(icon)
        self.value = value
        self.variant = variant
    }

    /// Creates a new `InfoData` value.
    /// - Parameters:
    ///   - id: The identifier for this value. This is used to be able to enumerate through InfoData values in an array in SwiftUI. Defaults to `UUID().uuidString`.
    ///   Depending on the value passed in here, the info component that is displayed will either be an `info` group or `info-label` group.
    ///   - value: The value to display as info.
    ///   - variant: A variant to be applied to the info component.
    public init(id: String = UUID().uuidString,
                value: String,
                variant: InfoVariant? = nil) {
        self.id = id
        self.style = nil
        self.value = value
        self.variant = variant
    }
}
