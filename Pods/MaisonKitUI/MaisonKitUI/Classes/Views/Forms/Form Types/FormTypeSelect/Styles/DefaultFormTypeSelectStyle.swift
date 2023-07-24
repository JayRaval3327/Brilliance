// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The default form type Select style.
public struct DefaultFormTypeSelectStyle: FormTypeSelectStyle {

    /// The alignment for the title and badge views. Defaults to `.center`.
    public let titleAndBadgeAlignment: VerticalAlignment

    /// Creates a new `DefaultFormTypeSelectStyle`.
    /// - Parameter titleAndBadgeAlignment: The alignment for the title and badge views. Defaults to `.center`.
    public init(titleAndBadgeAlignment: VerticalAlignment = .center) {
        self.titleAndBadgeAlignment = titleAndBadgeAlignment
    }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 0) {
            configuration.selectIcon
            configuration.image?.eraseToAnyView()
            HStack(alignment: self.titleAndBadgeAlignment, spacing: 1) {
                configuration.title
                configuration.badge
            }
            Spacer()
            configuration.subtitle?.eraseToAnyView()
                .lineLimit(1)
                .padding(.leading, 5)
            configuration.tag?.eraseToAnyView()
        }
    }
}

public extension FormTypeSelectStyle where Self == DefaultFormTypeSelectStyle {

    /// Convenience var to create a new `FormTypeSelectStyle` of type `DefaultFormTypeSelectStyle`
    static var `default`: some FormTypeSelectStyle { return DefaultFormTypeSelectStyle() }
}
