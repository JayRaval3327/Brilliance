// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public struct BlockStatsTitleStyleConfiguration {

    public struct Body: View {
        private let text: String

        public init(text: String) {
            self.text = text
        }

        public var body: some View {
            Text.body(self.text)
        }
    }

    public struct Subtitle: View {
        private let text: String

        public init(text: String) {
            self.text = text
        }

        public var body: some View {
            Text.subtitle(self.text)
        }
    }

    public private(set) var body: BlockStatsTitleStyleConfiguration.Body
    public private(set) var subtitle: BlockStatsTitleStyleConfiguration.Subtitle?

}
