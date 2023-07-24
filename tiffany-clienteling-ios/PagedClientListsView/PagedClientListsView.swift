// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI
import MaisonKit

/// Paged client lists view.
struct PagedClientListsView: View {

    private let clientLists: [ClientListDisplayable]
    private let numberOfItemsInGroup: Int
    private let presentMemberListScene: (String) -> Void
    @State private var index: Int = 0

    init(clientLists: [ClientListDisplayable],
         numberOfItemsInGroup: Int = 4,
         presentMemberListScene: @escaping (String) -> Void) {
        self.clientLists = clientLists
        self.numberOfItemsInGroup = numberOfItemsInGroup
        self.presentMemberListScene = presentMemberListScene
    }

    var body: some View {
        VStack(spacing: 0) {
            let groups = self.createListGroups()
            self.buildPages(groups: groups)
            PageIndicatorView(total: groups.count, currentIndex: self.$index)
        }
        .padding(.bottom)
    }

    private func buildPages(groups: [[ClientListDisplayable]]) -> some View {
        TabView(selection: self.$index) {
            ForEach(0 ..< groups.count, id: \.self) { index in
                self.buildGroupView(clientLists: groups[index])
            }
        }
        .frame(height: self.tabViewHeight)
        .tabViewStyle(.page(indexDisplayMode: .never))
        .indexViewStyle(.page(backgroundDisplayMode: .never))
    }

    /// `TabView`'s height isn't dynamic..
    private var tabViewHeight: CGFloat {
        175 * ceil(CGFloat(self.numberOfItemsInGroup) / CGFloat(self.numberOfColumns))
    }

    private var numberOfColumns: Int {
        guard self.numberOfItemsInGroup > 0 else { return 2 }
        return min(2, self.numberOfItemsInGroup)
    }

    private func createListGroups() -> [[ClientListDisplayable]] {
        var currentGroup = [ClientListDisplayable]()
        var groups: [[ClientListDisplayable]] = self.clientLists.reduce(into: []) { res, list in
            currentGroup.append(list)
            if currentGroup.count == self.numberOfItemsInGroup {
                res.append(currentGroup)
                currentGroup = []
            }
        }
        if !currentGroup.isEmpty {
            groups.append(currentGroup)
        }
        return groups
    }

    private func buildGroupView(clientLists: [ClientListDisplayable]) -> some View {
        GeometryReader { proxy in
            let size = proxy.size
            let columnWidth = (size.width / CGFloat(self.numberOfColumns)) - 5
            let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: self.numberOfColumns)
            LazyVGrid(columns: columns, spacing: 0) {
                ForEach(clientLists) { list in
                    Button {
                        self.presentMemberListScene(list.id)
                    } label: {
                        CardView(viewModel: CardViewModel(item: list.summaryDisplayable(list)),
                                 width: columnWidth,
                                 bottomPadding: 10)
                    }
                }
            }
            .frame(width: size.width, height: size.height, alignment: .top)
        }
        .padding(.horizontal)
    }
}

#if DEBUG
struct PagedClientListsView_Preview: PreviewProvider {
    static var previews: some View {
        PagedClientListsView(clientLists: (1...7).map { index in
            let image = ImageSource.url(MockData.getMockAssets().randomElement()!)
            return ClientListDisplayable(id: "\(index)",
                                         listInfo: .init(title: "Hello",
                                                         header: nil,
                                                         subtitle: "world",
                                                         backgroundImage: image,
                                                         variant: nil))
        }) { _ in }
        .environmentObject(Stylist.create())
    }
}
#endif
