// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI

/// Featured client lists view.
struct FeaturedClientListsView: View {

    private let clientLists: [ClientListDisplayable]
    private let presentMemberListScene: (String) -> Void

    /// Creates a new `FeaturedClientListsView`
    /// - Parameters:
    ///   - clientLists: The client lists.
    ///   - presentMemberListScene: A closure to perform to navigate to member list scene.
    init(clientLists: [ClientListDisplayable],
         presentMemberListScene: @escaping (String) -> Void) {
        self.clientLists = clientLists
        self.presentMemberListScene = presentMemberListScene
    }

    var body: some View {
        CarouselView(numberOfItems: self.clientLists.count,
                     itemAtIndex: { index, _ in
            CardView(viewModel: CardViewModel(item: self.clientLists[index].summaryDisplayable(self.clientLists[index])))
        },
                     onItemSelected: { index in
            self.presentMemberListScene(self.clientLists[index].id)
        })
    }
}
