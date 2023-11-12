// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

extension EnvironmentValues {
    var carouselModifier: CarouselModifier? {
        get { self[CarouselModifierKey.self] }
        set { self[CarouselModifierKey.self] = newValue }
    }
}

struct CarouselModifierKey: EnvironmentKey {
    static var defaultValue: CarouselModifier?
}

/// A modifier to apply to a carousel to construct stylable sub-groups.
/// Use this to create stylable groups for `carousel/large` and `carousel/compact` for example.
public struct CarouselModifier {

    /// The identifier to use for the group. This will be embedded inside the `carousel` component.
    public let identifier: StylistIdentifier
}

extension CarouselModifier: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(identifier: StylistIdentifier(value))
    }
}

public extension CarouselModifier {
    /// A convenience for creating the `large` modifier for carousel
    static var large: CarouselModifier = "large"
    /// A convenience for creating the `compact` modifier for carousel
    static var compact: CarouselModifier = "compact"
}

public extension View {

    /// Adds the given modifier to the environment so that the `Carousel` component is able to style itself correctly
    /// - Parameter modifier: The modifier to use for the carousel. Use one of the convenience modifiers or create your own.
    /// - Returns: A new view, with the environment modified to account for the given modifier
    func carouselModifier(_ modifier: CarouselModifier?) -> some View {
        self.environment(\.carouselModifier, modifier)
    }
}
