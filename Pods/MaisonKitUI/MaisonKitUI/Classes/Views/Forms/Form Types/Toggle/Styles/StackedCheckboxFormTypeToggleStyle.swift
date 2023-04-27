// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A checkbox toggle style.
/// Shows a custom toggle as a checkbox on the leading edge of the view
public struct StackedCheckboxFormTypeToggleStyle: FormTypeToggleStyle {

    /// Creates a new `DefaultFormTypeToggleStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        self.createToggleGroup(stylistGroup: "form-type-toggle-check-stacked", isSelected: configuration.value) {
            VStack(alignment: .titleAndSubtitleAlignment, spacing: 0) {
                HStack(spacing: 0) {
                    self.createCheckbox()
                    self.createLeadingIcon(configuration: configuration)
                    HStack(spacing: 5) {
                        configuration.title
                            .alignmentGuide(.titleAndSubtitleAlignment, computeValue: { dimension in dimension[.leading] })
                        if let badge = configuration.badge {
                            badge
                        }
                    }
                }
                self.createSubtitle(configuration: configuration)
                    .alignmentGuide(.titleAndSubtitleAlignment, computeValue: { dimension in dimension[.leading] })
            }
            Spacer()
            self.createTrailingIcon(configuration: configuration)
        }
    }
}

public extension FormTypeToggleStyle where Self == StackedCheckboxFormTypeToggleStyle {

    /// Convenience var to create a new `FormTypeToggleStyle` of type `StackedCheckboxFormTypeToggleStyle`
    static var checkboxStacked: some FormTypeToggleStyle { return StackedCheckboxFormTypeToggleStyle() }
}

private extension HorizontalAlignment {
    private enum TitleAndSubtitleAlignment: AlignmentID {
        static func defaultValue(in dimension: ViewDimensions) -> CGFloat {
            return dimension[.leading]
        }
    }

    static let titleAndSubtitleAlignment = HorizontalAlignment(TitleAndSubtitleAlignment.self)
}
