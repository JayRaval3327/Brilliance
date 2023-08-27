// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

public extension TimelineDisplayable.Entry {

    /// Creates an emty timeline displayable entry that just shows a line on the leading edge
    /// This is useful when you want to have a section with a title and a small spacer.
    static var empty: TimelineDisplayable.Entry {
        return self.init(id: UUID().uuidString,
                         filterId: "empty-section-filler",
                         cellProvider: TimelineEntryCellProvider(body: {
            Divider(orientation: .vertical)
                .frame(height: 20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, 17)
        }), action: nil)
    }
}
