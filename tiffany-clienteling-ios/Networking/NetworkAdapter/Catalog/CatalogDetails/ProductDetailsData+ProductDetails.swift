// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension ProductDetailsData {
    init(from product: ProductDetails) {
        // Temporary hack to show a video in the last carousel cell
        var mediaItems = product.images.compactMap { MediaType(imageStringURL: $0) }
        if let video = product.video {
            let videoThumbnail = video.thumbnail.map { ImageSource.url($0) }
            mediaItems.append(.video(
                source: .url(video.url),
                preview: videoThumbnail))
        }

        let price: String? = PriceType.getPrice(price: product.price)
        let salePrice: String? = PriceType.getPrice(price: product.price, withDiscount: true)

        self.init(productId: product.id,
                  productMasterId: product.masterId,
                  title: product.name,
                  subtitle: product.category.name,
                  sku: product.sku,
                  price: price,
                  salePrice: salePrice,
                  informationItems: product.information.map {
            let content: ProductInformationItem.ContentType = $0.isText ? .text($0.value) : .html($0.value)
            return ProductInformationItem(title: $0.name, content: content)
        },
                  mediaItems: .init(heroImageIndex: 0,
                                    carouselItems: mediaItems),
                  stockInformationType: .summaryAndDetails,
                  availability: product.availability.map { ProductAvailability($0) },
                  attributes: product.attributeValues.map { ProductAttributes(from: $0) }
        )
    }
}
