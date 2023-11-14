// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A utility view to display a horizontal stack of images for a carousel.
public struct ImageList: View {

    private let images: [CarouselImage]
    @Environment(\.carouselImageSize) private var imageSize

    // Initialiser left internal on purpose, this is a utility view that
    // does not need to be initialised outside of MaisonKitUI.
    internal init(images: [CarouselImage]) {
        self.images = images
    }

    public var body: some View {
        HStack(spacing: 8) {
            ForEach(self.images) { image in
                if let onTap = image.onTap {
                    Button(action: onTap, label: {
                        self.buildImage(source: image.source)
                    }).buttonStyle(.plain)
                } else {
                    self.buildImage(source: image.source)
                }
            }
        }.padding(.horizontal)
    }

    @ViewBuilder
    private func buildImage(source: ImageSource) -> some View {
        MaisonKitImage(source: source)
            .frame(width: self.imageSize.width, height: self.imageSize.height)
    }
}
