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
    @State private var dynamicHeight: CGFloat = .zero
    @State private var index: Int = 0
    @State private var dynamicWidth: CGFloat = UIScreen.main.bounds.width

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
        .frame(height: self.dynamicHeight + 20)
        .tabViewStyle(.page(indexDisplayMode: .never))
        .indexViewStyle(.page(backgroundDisplayMode: .never))
        .onPreferenceChange(ViewRectKey.self) { rects in
            guard let rect = rects.first else { return }
            self.dynamicHeight = max(self.dynamicHeight, rect.height)
            self.dynamicWidth = rect.width
        }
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

    @ViewBuilder
    private func buildGroupView(clientLists: [ClientListDisplayable]) -> some View {
        let columnWidth = (self.dynamicWidth / CGFloat(self.numberOfColumns)) - 5
        let columns = Array(repeating: GridItem(.flexible(),
                                                spacing: 0,
                                                alignment: .top),
                            count: self.numberOfColumns)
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
        .background(GeometryReader {
            Color.clear.preference(key: ViewRectKey.self,
                                   value: [$0.frame(in: .local)])
        })
        .frame(height: self.dynamicHeight, alignment: .top)
        .padding(.horizontal)
    }
}
/// A preference key to store a view's rect
struct ViewRectKey: PreferenceKey {
    typealias Value = [CGRect]
    static var defaultValue = [CGRect]()
    static func reduce(value: inout Value, nextValue: () -> Value) {
        value += nextValue()
    }
}

#if DEBUG
struct PagedClientListsView_Preview: PreviewProvider {
    static var previews: some View {
        PagedClientListsView(clientLists: (1...6).map { index in
            let image = ImageSource.url(MockData.getMockAssets().randomElement()!)
            let letters = (2...57).randomElement()!
            let string = String("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed sit amet volutpat elit. Fusce gravida sollicitudin elit ut vulputate. Fusce ipsum arcu, facilisis a justo egestas, vehicula venenatis purus.".prefix(letters))
            return ClientListDisplayable(id: "\(index)",
                                         listInfo: .init(title: string,
                                                         header: nil,
                                                         subtitle: "world",
                                                         backgroundImage: image,
                                                         variant: nil))
        }) { _ in }
        .environmentObject(Stylist.create())
    }
}
#endif
