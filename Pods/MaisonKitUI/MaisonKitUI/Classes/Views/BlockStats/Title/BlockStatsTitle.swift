// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

extension BlockStats {
    struct Title: View {

        @Environment(\.blockStatsTitleStyle) private var style

        private let value: String
        private let subtitle: String?

        init(value: String, subtitle: String?) {
            self.value = value
            self.subtitle = subtitle
        }

        var body: some View {
            self.style.makeBody(configuration: BlockStatsTitleStyleConfiguration(body: BlockStatsTitleStyleConfiguration.Body(text: self.value),
                                                                                 subtitle: self.subtitle.map { BlockStatsTitleStyleConfiguration.Subtitle(text: $0) }))
            .eraseToAnyView()
        }
    }
}
