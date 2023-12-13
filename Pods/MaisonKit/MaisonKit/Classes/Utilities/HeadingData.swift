// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

public struct HeadingData {
    /// A title for a heading. This is usually displayed prominently.
    public let title: String
    /// Optional. A subtitle for a heading. Displayed as a secondary text to add context.
    public let subtitle: String?
    /// Optional. An icon to display on a heading. Usually displayed as a large icon above the title.
    public let icon: ImageSource?
    /// Optional. The data to display on an Info component next to the subtitle.
    public let info: InfoData?

    /// Creates a new `HeadingData` instance.
    /// - Parameters:
    ///   - title: A title for this heading. This is displayed prominently in the heading.
    ///   - subtitle: Optional. A subtitle for this heading. Displayed as a secondary text to add context.
    ///   - icon: Optional. An icon to display on a heading. Usually displayed as a large icon above the title.
    ///   - info: Optional. The data to display on an Info component next to the subtitle.
    public init(title: String, subtitle: String? = nil, icon: ImageSource? = nil, info: InfoData? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.info = info
    }
}
