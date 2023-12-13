// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

private enum Constants {
    static let carouselSpacing: CGFloat = 10
}

struct CarouselView<CarouselItemView: View>: View {

    private let numberOfItems: Int
    private let itemAtIndex: (_ index: Int, _ isSelected: Bool) -> CarouselItemView
    private let showsScrollingIndicators: Bool
    private let scrollInset: CGFloat?
    private var onItemSelected: ((Int) -> Void)?

    private var selectedIndex: Binding<Int>?

    init(numberOfItems: Int,
         itemAtIndex: @escaping (_ index: Int, _ isSelected: Bool) -> CarouselItemView,
         showsScrollingIndicators: Bool = false,
         scrollInset: CGFloat? = nil,
         onItemSelected: ((Int) -> Void)? = nil,
         selectedIndex: Binding<Int>? = nil) {
        self.numberOfItems = numberOfItems
        self.itemAtIndex = itemAtIndex
        self.scrollInset = scrollInset
        self.showsScrollingIndicators = showsScrollingIndicators
        self.onItemSelected = onItemSelected
        self.selectedIndex = selectedIndex
    }

    var body: some View {
        StylableGroup("carousel") {
            ScrollViewReader { scrollProxy in
                ScrollView(.horizontal, showsIndicators: self.showsScrollingIndicators) {
                    LazyHStack(spacing: Constants.carouselSpacing) {
                        ForEach(Array(0..<self.numberOfItems), id: \.self, content: { index in
                            let isSelected = self.selectedIndex?.wrappedValue == index
                            if let onItemSelected = self.onItemSelected {
                                Button(action: {
                                    onItemSelected(index)
                                    self.selectedIndex?.wrappedValue = index
                                }, label: {
                                    self.itemAtIndex(index, isSelected)
                                })
                                .id(index)
                            } else {
                                self.itemAtIndex(index, isSelected)
                            }
                        })
                    }.padding(.horizontal, self.scrollInset)
                }.onChange(of: self.selectedIndex?.wrappedValue) { newIndex in
                    withAnimation(.easeOut) {
                        scrollProxy.scrollTo(newIndex, anchor: .center)
                    }
                }
            }
        }
    }
}

extension CarouselView where CarouselItemView == DefaultCarouselItemView {
    init(carouselItems: [MediaType],
         itemSize: CGSize = CGSize(width: 70, height: 70),
         showsScrollingIndicators: Bool = false,
         scrollInset: CGFloat? = nil,
         onItemSelected: ((Int) -> Void)? = nil,
         selectedIndex: Binding<Int>? = nil,
         isPreviewMode: Bool = true) {
        self.numberOfItems = carouselItems.count
        self.itemAtIndex = { index, isSelected in
            return DefaultCarouselItemView(mediaType: carouselItems[index],
                                           itemSize: itemSize,
                                           isSelected: isSelected,
                                           isPreviewMode: isPreviewMode)
        }
        self.scrollInset = scrollInset
        self.showsScrollingIndicators = showsScrollingIndicators
        self.onItemSelected = onItemSelected
        self.selectedIndex = selectedIndex
    }
}
