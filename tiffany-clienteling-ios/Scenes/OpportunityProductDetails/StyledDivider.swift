//
//  StyledDivider.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//

import SwiftUI
import StylableSwiftUI

struct StyledDivider: View {

    enum Orientation {
        case vertical
        case horizontal
    }

    var variant: String?
    var orientation: Orientation

    init(variant: String? = nil, orientation: Orientation = .horizontal) {
        self.variant = variant
        self.orientation = orientation
    }

    var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "divider", variant: self.variant)) {
            // We used to use a `Divider` here, but it is difficult to style
            // with the stylist (the background property didn't seem to work very well with clear backgrounds)
            // So instead we use a `Rectangle` of height 1 and set the foreground and accent colors to `.clear`.
            self.divider
                .accentColor(.clear)
                .foregroundColor(.clear)
                .style("background")
        }
    }

    @ViewBuilder
    private var divider: some View {
        switch orientation {
        case .horizontal:
            Rectangle().frame(maxWidth: .infinity,
                              minHeight: 1,
                              idealHeight: 1,
                              maxHeight: 1)
        case .vertical:
            Rectangle().frame(minWidth: 1,
                              idealWidth: 1,
                              maxWidth: 1,
                              maxHeight: .infinity)
        }
    }
}
