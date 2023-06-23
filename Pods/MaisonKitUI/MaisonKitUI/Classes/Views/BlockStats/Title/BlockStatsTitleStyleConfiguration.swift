// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public struct BlockStatsTitleStyleConfiguration {

    public struct Body: View {
        private let text: String

        public init(text: String) {
            self.text = text
        }

        public var body: some View {
            return Text(self.text)
                .style("body")
        }
    }

    public struct Subtitle: View {
        private let text: String

        public init(text: String) {
            self.text = text
        }

        public var body: some View {
            return Text(self.text)
                .style("subtitle")
        }
    }

    public private(set) var body: BlockStatsTitleStyleConfiguration.Body
    public private(set) var subtitle: BlockStatsTitleStyleConfiguration.Subtitle?

}
