// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct ProductCarouselHeroScrollable: View {

    private enum Constants {
        static let heroImageHeight: CGFloat = 270
    }

    let imageDisplayable: HeroCarouselItems
    let availability: ProductAvailability?
    let menuActions: ((Binding<Int>) -> [MenuAction])?
    let handleActionType: ((ActionType) -> Void)?

    @Binding private var selectedImageIndex: Int

    init(imageDisplayable: HeroCarouselItems,
         availability: ProductAvailability? = nil,
         menuActions: ((Binding<Int>) -> [MenuAction])? = nil,
         handleActionType: ((ActionType) -> Void)? = nil,
         selectedImageIndex: Binding<Int>) {
        self.imageDisplayable = imageDisplayable
        self.availability = availability
        self.menuActions = menuActions
        self.handleActionType = handleActionType
        self._selectedImageIndex = selectedImageIndex
    }

    var body: some View {
        GeometryReader { geometry in
            TabView(selection: self.$selectedImageIndex) {
                self.allHeroItems(geometry: geometry)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        }.frame(height: Constants.heroImageHeight)
    }

    @ViewBuilder
    private func allHeroItems(geometry: GeometryProxy) -> some View {
        ForEach(0..<self.imageDisplayable.carouselItems.count, id: \.self) { index in
            self.heroContent(at: index, width: geometry.size.width - 32)
                .padding(.horizontal, 16)
        }
    }

    @ViewBuilder
    private func heroContent(at index: Int, width: Double) -> some View {
        let item = self.imageDisplayable.carouselItems[index]
        let heroMediaView = HeroImageView(source: item, height: Constants.heroImageHeight, width: width)
            .setProductAvailability(self.availability)
        Group {
            if let menuActions, let handleActionType {
                heroMediaView.contextMenu(actions: menuActions(.constant(index)), performActionType: handleActionType)
            } else {
                heroMediaView
            }
        }
        .id(index)
    }
}

private struct HeroImageView: View {

    let source: MediaType
    let height: CGFloat?
    let width: CGFloat?

    init(source: MediaType, height: CGFloat? = nil, width: CGFloat? = nil) {
        self.source = source
        self.height = height
        self.width = width
    }

    var body: some View {
        MediaTypeView(source: self.source,
                      enableImageZoom: true,
                      isPreviewMode: false)
        .videoAspectRatio(.resizeAspect)
        .frame(width: self.width, height: self.height)
        .aspectRatio(contentMode: .fit)
        .asImageBackground()
    }
}
