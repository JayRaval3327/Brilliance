// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A tappable image to display on a `Carousel` view.
public struct CarouselImage: Identifiable {
    /// The identifier for this image. Defaults to `UUID().uuidString` if no value is provided.
    /// You don't usually need to provide this, since it is used for layour purposes inside the carousel.
    public let id: String
    /// The source of the image. If an image from a URL is used, MaisonKitUI will display the loading state while it is being downloaded.
    public let source: ImageSource
    /// Optional. A closure to execute when the image is tapped.
    public let onTap: (() -> Void)?

    /// Creates a new `CarouselImage` instance.
    /// - Parameters:
    ///   - id: The identifier for this image. Defaults to `UUID().uuidString` if no value is provided.
    ///   You don't usually need to provide this, since it is used for layour purposes inside the carousel.
    ///   - source: The source of the image. If an image from a URL is used, MaisonKitUI will display the loading state while it is being downloaded.
    ///   - onTap: Optional. A closure to execute when the image is tapped. Defaults to `nil`.
    public init(id: String = UUID().uuidString, source: ImageSource, onTap: (() -> Void)? = nil) {
        self.id = id
        self.source = source
        self.onTap = onTap
    }
}
