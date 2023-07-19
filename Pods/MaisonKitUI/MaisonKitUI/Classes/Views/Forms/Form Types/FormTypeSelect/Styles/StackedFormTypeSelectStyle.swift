// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The stacked style for `FormTypeSelect`.
public struct StackedFormTypeSelectStyle: FormTypeSelectStyle {

    /// The alignment for the title and badge views. Defaults to `.center`.
    public let titleAndBadgeAlignment: VerticalAlignment

    /// Creates a new `StackedFormTypeSelectStyle`.
    /// - Parameter titleAndBadgeAlignment: The alignment for the title and badge views. Defaults to `.center`.
    public init(titleAndBadgeAlignment: VerticalAlignment = .center) {
        self.titleAndBadgeAlignment = titleAndBadgeAlignment
    }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 0) {
                configuration.selectIcon
                configuration.image?.eraseToAnyView()
                HStack(alignment: self.titleAndBadgeAlignment, spacing: 1) {
                    configuration.title
                    configuration.badge
                }
                Spacer()
                configuration.tag?.eraseToAnyView()
            }
            if let subtitle = configuration.subtitle {
                HStack(spacing: 0) {
                    configuration.selectIcon.hidden()
                    configuration.image?.eraseToAnyView().hidden().frame(height: 1)
                    subtitle.eraseToAnyView()
                }
            }
        }
    }
}

public extension FormTypeSelectStyle where Self == StackedFormTypeSelectStyle {

    /// Convenience var to create a new `FormTypeSelectStyle` of type `StackedFormTypeSelectStyle`
    static var stacked: some FormTypeSelectStyle { return StackedFormTypeSelectStyle() }
}
