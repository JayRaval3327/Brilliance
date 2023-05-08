// Copyright © 2022 LVMH. All rights reserved.

import MaisonKit

struct CuratorTemplateProduct {
    let name: String
    let price: String
    let salePrice: String?
    let description: String
    let images: [URL]
    let link: URL
}

struct CuratorTemplateParsing {
    /**
     This function helps to parse HTML template with the following structure:
     ```
     <!-- START PRODUCT HERO -->

     <!-- START 1 IMAGE -->
     {@Product.Image1}
     <!-- END 1 IMAGE -->
     <!-- START 2 IMAGES -->
     {@Product.Image1}
     {@Product.Image2}
     <!-- END 2 IMAGES -->
     <!-- START 3 IMAGES -->
     <!-- END 3 IMAGES -->
     <!-- START 4 IMAGES -->
     <!-- END 4 IMAGES -->
     <!-- START 5 IMAGES -->
     <!-- END 5 IMAGES -->

     {@Product.Name}
     {@Product.Description}
     {@Product.Link}

     <!-- Start Price -->
     {@Product.Price}
     <!-- End Price -->
     <!-- Start Markdown Price -->
     {@Product.Price}
     {@Product.MarkdownPrice}
     <!-- End Markdown Price -->

     <!-- END PRODUCT HERO -->

     <!-- START PRODUCT CONTENT - 2 Columns -->

     <!-- START PRODUCT -->

     {@Product.Name}
     {@Product.Description}
     {@Product.Link}
     {@Product.Image}

     <!-- Start Price -->
     {@Product.Price}
     <!-- End Price -->
     <!-- Start Markdown Price -->
     {@Product.Price}
     {@Product.MarkdownPrice}
     <!-- End Markdown Price -->

     <!-- END PRODUCT -->

     <!-- START EMPTY CELL -->
     <!-- END EMPTY CELL -->

     <!-- END PRODUCT CONTENT - 2 Columns -->
     */
    static func getProductsPlaceholders(products: [CuratorTemplateProduct]) -> [TemplatePlaceholder] {
        var placeholders: [TemplatePlaceholder] = []
        placeholders.append(getProductHeroPlaceholder(product: products.first))
        placeholders.append(getMoreProductsPlaceholder(products: Array(products.dropFirst())))
        return placeholders
    }
}

private extension CuratorTemplateParsing {
    static func getProductHeroPlaceholder(product: CuratorTemplateProduct?) -> TemplatePlaceholder {
        var placeholders: [TemplatePlaceholder] = []
        if let product = product {
            placeholders.append(.replace(placeholder: "{@Product.Name}", replaceWith: product.name))
            placeholders.append(.replace(placeholder: "{@Product.Description}", replaceWith: product.description))
            placeholders.append(.replace(placeholder: "{@Product.Link}", replaceWith: product.link.description))
            placeholders += getProductHeroImagesPlaceholders(images: product.images)
            placeholders += getProductPricePlaceholders(product: product)
        }
        return .replaceRepeat(repeatPrefix: "<!-- START PRODUCT HERO -->",
                              repeatSufix: "<!-- END PRODUCT HERO -->",
                              placeholders: placeholders.isEmpty ? [] : [placeholders])
    }

    static func getProductHeroImagesPlaceholders(images: [URL]) -> [TemplatePlaceholder] {
        var placeholders: [TemplatePlaceholder] = []

        let imagesPlaceholders: [TemplatePlaceholder] = images.enumerated().map { (index, element) in
            TemplatePlaceholder.replace(placeholder: "{@Product.Image\(index+1)}", replaceWith: "\(element)")
        }

        placeholders.append(.replaceRepeat(repeatPrefix: "<!-- START 1 IMAGE -->",
                                           repeatSufix: "<!-- END 1 IMAGE -->",
                                           placeholders: imagesPlaceholders.count == 1 ? [imagesPlaceholders] : []))
        placeholders.append(.replaceRepeat(repeatPrefix: "<!-- START 2 IMAGES -->",
                                           repeatSufix: "<!-- END 2 IMAGES -->",
                                           placeholders: imagesPlaceholders.count == 2 ? [imagesPlaceholders] : []))
        placeholders.append(.replaceRepeat(repeatPrefix: "<!-- START 3 IMAGES -->",
                                           repeatSufix: "<!-- END 3 IMAGES -->",
                                           placeholders: imagesPlaceholders.count == 3 ? [imagesPlaceholders] : []))
        placeholders.append(.replaceRepeat(repeatPrefix: "<!-- START 4 IMAGES -->",
                                           repeatSufix: "<!-- END 4 IMAGES -->",
                                           placeholders: imagesPlaceholders.count == 4 ? [imagesPlaceholders] : []))
        placeholders.append(.replaceRepeat(repeatPrefix: "<!-- START 5 IMAGES -->",
                                           repeatSufix: "<!-- END 5 IMAGES -->",
                                           placeholders: imagesPlaceholders.count == 5 ? [imagesPlaceholders] : []))
        return placeholders
    }

    static func getMoreProductsPlaceholder(products: [CuratorTemplateProduct]) -> TemplatePlaceholder {
        var placeholders: [[TemplatePlaceholder]] = []
        if !products.isEmpty {
            var products = products
            if products.count % 2 == 1 {
                placeholders.append(getPairOfProductsPlaceholders(product1: products[0], product2: nil))
                products = Array(products.dropFirst())
            }
            let evenIndexes = Array(stride(from: 0, to: products.count, by: 2))
            placeholders += evenIndexes.map { index in
                let product1 = products[index]
                let product2 = products[index + 1]
                return getPairOfProductsPlaceholders(product1: product1, product2: product2)
            }
        }

        return .replaceRepeat(repeatPrefix: "<!-- START PRODUCT CONTENT - 2 Columns -->",
                              repeatSufix: "<!-- END PRODUCT CONTENT - 2 Columns -->",
                              placeholders: placeholders)
    }

    static func getPairOfProductsPlaceholders(product1: CuratorTemplateProduct, product2: CuratorTemplateProduct?) -> [TemplatePlaceholder] {
        var placeholders: [TemplatePlaceholder] = []

        var productsPlaceholders: [[TemplatePlaceholder]] = [getProductPlaceholders(product: product1)]
        if let product2 = product2 {
            productsPlaceholders.append(getProductPlaceholders(product: product2))
        } else {
            placeholders.append(.replaceRepeat(repeatPrefix: "<!-- START EMPTY CELL -->",
                                               repeatSufix: "<!-- END EMPTY CELL -->",
                                               placeholders: [[]]))
        }
        placeholders.append(.replaceRepeat(repeatPrefix: "<!-- START PRODUCT -->",
                                           repeatSufix: "<!-- END PRODUCT -->",
                                           placeholders: productsPlaceholders))
        return placeholders
    }

    static func getProductPlaceholders(product: CuratorTemplateProduct) -> [TemplatePlaceholder] {
        return [
            .replace(placeholder: "{@Product.Name}", replaceWith: product.name),
            .replace(placeholder: "{@Product.Description}", replaceWith: product.description),
            .replace(placeholder: "{@Product.Image}", replaceWith: product.images.first.map { "\($0)" } ?? "" ),
            .replace(placeholder: "{@Product.Link}", replaceWith: product.link.description)
        ] + getProductPricePlaceholders(product: product)
    }

    static func getProductPricePlaceholders(product: CuratorTemplateProduct) -> [TemplatePlaceholder] {
        let pricePlaceholder: TemplatePlaceholder = .replace(placeholder: "{@Product.Price}",
                                                             replaceWith: product.price)
        let salePricePlaceholder: TemplatePlaceholder = .replace(placeholder: "{@Product.MarkdownPrice}",
                                                                 replaceWith: product.salePrice ?? "")
        return [
            .replaceRepeat(repeatPrefix: "<!-- Start Price -->",
                           repeatSufix: "<!-- End Price -->",
                           placeholders: product.salePrice == nil ? [[pricePlaceholder]] : []),
            .replaceRepeat(repeatPrefix: "<!-- Start Markdown Price -->",
                           repeatSufix: "<!-- End Markdown Price -->",
                           placeholders: product.salePrice != nil ? [[pricePlaceholder, salePricePlaceholder]] : [])
        ]
    }
}
