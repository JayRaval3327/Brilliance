// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension CardViewModel {
    init(item: ClientListDisplayable.SummaryDisplayable) {
        let imageSource: ImageSource = item.backgroundImage != nil ? item.backgroundImage! : .system(name: "blank")
        self.init(id: item.id,
                  imageSource: imageSource,
                  topText: item.tag,
                  title: item.title,
                  subtitle: item.subtitle)
    }
}
