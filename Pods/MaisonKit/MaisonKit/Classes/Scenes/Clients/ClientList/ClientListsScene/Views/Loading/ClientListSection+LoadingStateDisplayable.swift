// Copyright © 2021 LVMH. All rights reserved.

import Foundation

extension ClientListSections {
    static let loadingStateDisplayable: ClientListSections = {
        return ClientListSections(featured: ClientListSectionDisplayable(title: "Featured lists",
                                                                         listTypeIdentifier: "identifier",
                                                                         clientLists: (0...5).map { _ in ClientListDisplayable.featuredListLoadingStateDisplayable }),
                                  personal: ClientListSectionDisplayable(title: "Personal lists",
                                                                         listTypeIdentifier: "identifier2",
                                                                         clientLists: (0...5).map { _ in ClientListDisplayable.personalListLoadingStateDisplayable }))
    }()
}
