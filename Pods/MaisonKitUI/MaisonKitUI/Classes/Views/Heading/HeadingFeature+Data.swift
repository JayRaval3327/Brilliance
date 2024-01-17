// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension HeadingFeature {
    /// A value to hold information that can be used to create a new `HeadingFeature`
    struct Data {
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

    /// Creates a new `HeadingFeature` view with a given `HeadingFeature.Data` value.
    /// - Parameter data: the value to use to populate the view.
    init(data: HeadingFeature.Data) {
        self.init(icon: data.icon, title: data.title, subtitle: data.subtitle, info: data.info.map {
            switch $0.style {
            case .label(let string):
                return Info(label: string, value: $0.value, variant: $0.variant)
            case .icon(let imageSource):
                return Info(icon: imageSource, value: $0.value, variant: $0.variant)
            case .none:
                return Info(infoValue: $0.value, variant: $0.variant)
            }
        })
    }
}
