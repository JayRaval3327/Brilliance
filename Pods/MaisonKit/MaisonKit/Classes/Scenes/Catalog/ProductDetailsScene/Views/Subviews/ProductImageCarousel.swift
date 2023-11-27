// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A carousel of images with one large hero image.
/// The small images in the scrolling carousel underneath the hero image
/// can be selected and when they are they take the hero image's positioin.
/// Because of this, usually the data you pass into this view will have the hero image
/// and the first image in the carousel repeated.
struct ProductImageCarousel: View {

    private enum Constants {
        static let heroImageHeight: CGFloat = 270
    }

    let imageDisplayable: HeroCarouselItems
    let availability: ProductAvailability?
    let menuActions: ((Binding<Int>) -> [MenuAction])?
    let handleActionType: ((ActionType) -> Void)?

    @State private var selectedImageIndex: Int = 0

    init(imageDisplayable: HeroCarouselItems,
         availability: ProductAvailability?,
         menuActions: ((Binding<Int>) -> [MenuAction])? = nil,
         handleActionType: ((ActionType) -> Void)? = nil) {
        self.imageDisplayable = imageDisplayable
        self.availability = availability
        self.menuActions = menuActions
        self.handleActionType = handleActionType
    }

    var body: some View {
        VStack {
            ProductCarouselHeroScrollable(imageDisplayable: self.imageDisplayable,
                                          availability: self.availability,
                                          menuActions: self.menuActions,
                                          handleActionType: self.handleActionType,
                                          selectedImageIndex: self.$selectedImageIndex)
            .padding(.vertical)
            if self.imageDisplayable.carouselItems.count > 1 {
                CarouselView(carouselItems: self.imageDisplayable.carouselItems,
                             onItemSelected: { self.selectedImageIndex = $0 },
                             selectedIndex: self.$selectedImageIndex)
            }
        }
    }
}

struct ProductImageCarousel_Previews: PreviewProvider {
    static var previews: some View {
        ProductImageCarousel(
            imageDisplayable: HeroCarouselItems(
                heroImageIndex: 0,
                carouselItems: [.image(source: .system(name: "star"))]),
            availability: nil)
    }
}
