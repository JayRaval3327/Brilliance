// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

extension FormTypeToggleStyle {
    @ViewBuilder
    func createTrailingIcon(configuration: FormTypeToggleStyleConfiguration) -> some View {
        if let icon = configuration.trailingIcon {
            Spacer().frame(width: 5)
            icon
        }
    }

    @ViewBuilder
    func createTitleAndBadge(configuration: FormTypeToggleStyleConfiguration) -> some View {
        HStack(spacing: 5) {
            configuration.title
            if let badge = configuration.badge {
                badge
            }
        }
    }

    @ViewBuilder
    func createSubtitle(configuration: FormTypeToggleStyleConfiguration) -> some View {
        if let subtitle = configuration.subtitle {
            subtitle
        }
    }

    @ViewBuilder
    func createLeadingIcon(configuration: FormTypeToggleStyleConfiguration) -> some View {
        if let icon = configuration.icon {
            icon
            Spacer().frame(width: 8)
        }
    }

    @ViewBuilder
    func createCheckbox() -> some View {
        HStack(spacing: 0) {
            MaisonKitImage(source: .styledImage(identifier: "icon-select")).frame(width: 20, height: 20)
            Spacer().frame(width: 8)
        }
    }

    @ViewBuilder
    func createToggleGroup<V: View>(stylistGroup: String, isSelected: Bool, @ViewBuilder _ content: @escaping () -> V) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: stylistGroup, variant: isSelected ? "selected" : nil)) {
            HStack(spacing: 0) {
                content()
            }
        }
    }
}
