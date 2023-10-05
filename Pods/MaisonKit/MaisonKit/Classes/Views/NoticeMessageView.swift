// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

extension View {

    private func buildVariant(from variant: String?) -> BannerVariant? {
        if let variant {
            return BannerVariant(rawValue: variant)
        }
        return nil
    }

    func withNoticeText(text: String?, variant: String? = nil) -> some View {
        VStack(spacing: 0) {
            if let text {
                Banner(title: text, variant: self.buildVariant(from: variant))
                    .transition(.move(edge: .top))
                    .animation(.easeOut, value: text)
                    .accessibilityIdentifier("banner")
            }
            self
        }
    }
}
