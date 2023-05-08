// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension ProductMasterDetailsData {
    init(from master: MasterDetails) {
        // Temporary hack to show a video in the last carousel cell
        var mediaItems = master.images.compactMap { MediaType(imageStringURL: $0) }
        if let video = master.video {
            let videoThumbnail = video.thumbnail.map { ImageSource.url($0) }
            mediaItems.append(.video(
                source: .url(video.url),
                preview: videoThumbnail))
        }

        let priceRangeObj = master.priceRange.map { MasterSummary.MasterSummaryPriceRange(max: $0.max, min: $0.min) }
        let price: String? = PriceType.getPrice(priceRange: priceRangeObj)
        let salePrice: String? = PriceType.getPrice(priceRange: priceRangeObj, withDiscount: true)

        self.init(id: master.id,
                  title: master.name,
                  subtitle: master.category.name,
                  price: price,
                  salePrice: salePrice,
                  informationItems: master.information.map {
            let content: ProductInformationItem.ContentType = $0.isText ? .text($0.value) : .html($0.value)

            return ProductInformationItem(title: $0.name, content: content)
        },
                  mediaItems: .init(heroImageIndex: 0,
                                    carouselItems: mediaItems),
                  stockInformationType: .summaryAndDetails,
                  attributes: ProductAttributes(from: master)
        )
    }
}
