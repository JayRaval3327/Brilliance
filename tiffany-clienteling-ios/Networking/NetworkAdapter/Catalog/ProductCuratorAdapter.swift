// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import Photos
import Combine
import MaisonKit
import Moya

struct CuratorError: Error {
    let message: String

    static func cancelled() -> CuratorError {
        return CuratorError(message: "Request cancelled")
    }
}

extension NetworkAdapter: ProductCuratorAdapter {
    static var currentCurationId: String?

    func initCurator() {
        guard Features.manager.isEnabled(.productCurator) else {
            return
        }
        // we don't use the products data so we don't need to send the shop id
        self.networking.curationControllerFindAll(shopId: nil, acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
            .sink(receiveCompletion: { completion in
                switch completion {
                case .failure:
                    Self.currentCurationId = nil
                    UserDefaultsProductCuratorStore.default.removeAll()
                case .finished:
                    break
                }
            }, receiveValue: { result in
                let currentCuration = result.curations.first(where: { curation in !curation.readOnly })
                let curationProducts = currentCuration?.items.map { $0.productId } ?? []
                Self.currentCurationId = currentCuration?.id
                UserDefaultsProductCuratorStore.default.set(curationProducts)
            })
            .store(in: &self.cancellables)
    }

    func getProductsPublisher() -> AnyPublisher<[ProductReference], Never> {
        return UserDefaultsProductCuratorStore.default.$products.eraseToAnyPublisher()
    }

    func contains(reference: ProductReference) -> Bool {
        return UserDefaultsProductCuratorStore.default.contains(reference)
    }

    func addProduct(reference: ProductReference) -> VoidResultPublisher {
        UserDefaultsProductCuratorStore.default.add(reference)
        let curatorBodyToUpdate = CreateOrUpdateCurationBody(
            items: UserDefaultsProductCuratorStore.default.products.map { CreateProductCurationItem(productId: $0) },
            name: "My Curator")
        if let curationId = Self.currentCurationId {
            return self.networking.curationControllerUpdateOne(curationId: curationId,
                                                               createOrUpdateCurationBody: curatorBodyToUpdate)
                .mapToResultViewModel { _ in }
                .handleEvents(receiveCompletion: { completion in
                    switch completion {
                    case .finished: break
                    case .failure:
                        UserDefaultsProductCuratorStore.default.remove(reference)
                    }
                }).eraseToAnyPublisher()
        } else {
            return self.networking.curationControllerCreate(createOrUpdateCurationBody: curatorBodyToUpdate)
                .unwrapDefaultSuccessResponse()
                .handleEvents(receiveOutput: { curation in
                    Self.currentCurationId = curation.id
                }, receiveCompletion: { completion in
                    switch completion {
                    case .finished: break
                    case .failure:
                        UserDefaultsProductCuratorStore.default.remove(reference)
                    }
                })
                .mapToResultViewModel(responseMap: { _ in })
        }
    }

    func removeProduct(reference: ProductReference) -> VoidResultPublisher {
        UserDefaultsProductCuratorStore.default.remove(reference)
        guard let curationId = Self.currentCurationId else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No curation found"))) // Shouldn't happen
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        return self.networking.curationControllerRemoveProduct(curationId: curationId, productId: reference)
            .mapToResultViewModel { _ in }
            .handleEvents(receiveCompletion: { completion in
                switch completion {
                case .finished: break
                case .failure:
                    UserDefaultsProductCuratorStore.default.add(reference)
                }
            }).eraseToAnyPublisher()
    }

    func clear() -> VoidResultPublisher {
        guard let curationId = Self.currentCurationId else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No curation found"))) // Shouldn't happen
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        let products = UserDefaultsProductCuratorStore.default.products
        UserDefaultsProductCuratorStore.default.removeAll()
        return self.networking.curationControllerEmptyCuration(curationId: curationId)
            .mapToResultViewModel { _ in }
            .handleEvents(receiveCompletion: { completion in
                switch completion {
                case .finished: break
                case .failure:
                    for product in products {
                        UserDefaultsProductCuratorStore.default.add(product)
                    }
                }
            }).eraseToAnyPublisher()
    }

    func fetchProductCuratorActions() -> AnyPublisher<Result<[ButtonAction], ErrorDisplayable>, Error> {
        guard let curationId = Self.currentCurationId else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No curation found"))) // Shouldn't happen
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }

        let productIds = UserDefaultsProductCuratorStore.default.products
        if productIds.isEmpty { return Just(.success([])).setFailureType(to: Error.self).eraseToAnyPublisher() }

        let getActions: (ProductsDetailsResult, Curation) -> [ButtonAction] = { (productsResult, curationResult) in
            return [
                getPayByLinkAction(products: productsResult.products),
                getCuratorShareAction(curation: curationResult)
            ].compactMap { $0 }
        }

        let productsPublisher = self.networking.getProductsV1ProductsProductIdsOrUpcs(productIdsOrUpcs: productIds,
                                                                                      shopId: Self.currentStoreCode,
                                                                                      currencyCode: Self.currentCurrencyCode,
                                                                                      ignoreNotFoundErrors: false,
                                                                                      attributes: nil,
                                                                                      acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
        let curationPublisher = self.networking.curationControllerFindOne(curationId: curationId,
                                                                          shopId: Self.currentStoreCode,
                                                                          currencyCode: Self.currentCurrencyCode,
                                                                          acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()

        return Publishers.Zip(productsPublisher, curationPublisher)
            .map(getActions)
            .mapToResultViewModel(responseMap: { $0 })
    }

    func getProductDisplayables() -> AnyPublisher<Result<[CuratedProductDisplayable], ErrorDisplayable>, Error> {
        guard let curationId = Self.currentCurationId else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No curation found"))) // Shouldn't happen
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        return self.networking.curationControllerFindOne(curationId: curationId,
                                                         shopId: Self.currentStoreCode,
                                                         currencyCode: Self.currentCurrencyCode,
                                                         acceptLanguage: self.currentAcceptLanguageHeaderValue)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { result in
            return result.items.map {
                CuratedProductDisplayable(from: $0)
            }
        }
    }

    func getProductAssets(reference: ProductReference) -> AnyPublisher<Result<ChooseAssetsDisplayable, ErrorDisplayable>, Error> {
        guard let curationId = Self.currentCurationId else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No curation found"))) // Shouldn't happen
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        return self.networking.curationControllerFindOne(curationId: curationId,
                                                         shopId: Self.currentStoreCode,
                                                         currencyCode: Self.currentCurrencyCode,
                                                         acceptLanguage: self.currentAcceptLanguageHeaderValue)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { result in
            let assets = result.items.first { $0.productId == reference }?.assets ?? []
            let assetObjects = assets.map { ChooseAssetsItem(id: $0.id,
                                                             asset: MediaType.image(source: ImageSource.url($0.url))) }
            return ChooseAssetsDisplayable(
                assets: Array(assetObjects.dropFirst(1)),
                heroAsset: assetObjects.first,
                selectedAssetsIds: assets.filter { $0.isSelected }.map { $0.id })
        }
    }

    func updateSelectedProductAssets(reference: ProductReference,
                                     assetIds: [ChooseAssetsItemID],
                                     personalAssets: [UploadableAsset]) -> VoidResultPublisher {
        guard let curationId = Self.currentCurationId else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No curation found")))
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        if personalAssets.isEmpty {
            return self.saveSelectedAssets(curationId: curationId, productId: reference, assetIds: assetIds)
                .mapToResultViewModel { }
        } else {
            let files = personalAssets.compactMap { asset -> FileUpload? in
                guard let mimeType = asset.mediaType.mimeType, let ext = asset.mediaType.extension else { return nil }
                return FileUpload(data: asset.data, mimeType: mimeType, fileName: "\(asset.id)\(ext)")
            }
            let uploadAssetBody = UploadAssetBody(assets: files, productIds: [reference])
            return self.networking.curationControllerUploadAssets(curationId: curationId, uploadAssetBody: uploadAssetBody)
                .unwrapDefaultSuccessResponse()
                .flatMap { [weak self] result -> AnyPublisher<Void, Error> in
                    guard let self = self else {
                        return Fail(error: MoyaError.underlying(CuratorError.cancelled(), nil))
                            .eraseToAnyPublisher()
                    }
                    return self.saveSelectedAssets(curationId: curationId,
                                                   productId: reference,
                                                   assetIds: assetIds + result)
                    .mapError { $0 }
                    .eraseToAnyPublisher()
                }
                .mapToResultViewModel { }
        }
    }

    func getCuratorClientOutreachChannels(clientID: String) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> {
        return self.getClientOutreachChannels(clientID: clientID, channelTypes: [.text])
    }

    func getCuratorTemplates(clientId: String) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error> {
        let templatesPublisher = self.networking.templatesControllerFindAll(category: .curator)
            .unwrapDefaultSuccessResponse()
        let clientPlaceholderFieldsPublisher = self.getClientPlaceholderFieldsPublisher(clientId: clientId)

        return Publishers.Zip(templatesPublisher, clientPlaceholderFieldsPublisher)
            .map { (templatesResponse, clientPlaceholderFields) -> TemplatesDisplayable in
                let placeholderFields = clientPlaceholderFields + self.getUserPlaceholderFields()
                return TemplatesDisplayable(templatesResponse.data.result,
                                            placeholders: placeholderFields,
                                            localTemplates: [ .localCuratorTemplate ])
            }
            .flatMap(self.getCuratorTemplatesWithProducts)
            .mapToResultViewModel { $0 }
    }

    private func getCuratorTemplatesWithProducts(displayable: TemplatesDisplayable) -> AnyPublisher<TemplatesDisplayable, Error> {
        var productPlaceholdersPublishers = [AnyPublisher<[TemplatePlaceholder], Error>]()
        let languages = displayable.languages.filter { $0 != .allLanguages }.map { $0.code }
        languages.forEach { language in
            productPlaceholdersPublishers.append(self.getCuratorProductsPlaceholderFieldsPublisher(language: language))
        }
        return ZipMany(productPlaceholdersPublishers)
            .map { placeholders in
                var languagePlaceholders: [String: [TemplatePlaceholder]] = [:]
                languages.enumerated().forEach { (index, code) in
                    languagePlaceholders[code] = placeholders[index]
                }
                let templates = displayable.templates.map { template -> Template in
                    guard let placeholders = languagePlaceholders[template.languageCode] else {
                        return template
                    }
                    return Template(id: template.id,
                                    name: template.name,
                                    languageCode: template.languageCode,
                                    subject: template.subject,
                                    preview: template.preview,
                                    content: template.content.replace(placeholders: placeholders),
                                    contentType: template.contentType,
                                    skipsFiltering: template.skipsFiltering)
                }
                return TemplatesDisplayable(templates: templates, languages: displayable.languages)
            }
            .eraseToAnyPublisher()
    }

    func createCuratorInteraction(interaction: OutreachInteractionCreation) -> VoidResultPublisher {
        // When we want to create the interaction is because we have shared the curator.
        // In this case, we want to:
        // 1. Freeze the curation
        // 2. Create the interaction with the frozen curation
        // 3. Duplicate the frozen curation and set that as the "active
        guard let curationID = Self.currentCurationId else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No curation found")))
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        return self.networking.curationControllerDuplicate(curationId: curationID)
            .unwrapDefaultSuccessResponse()
            .handleEvents(receiveOutput: { response in
                Self.currentCurationId = response.id
            })
            .flatMap { [networking] _ in
                networking.curationControllerFreeze(curationId: curationID)
                    .unwrapDefaultSuccessResponse()
            }
            .mapError { $0 }
            .flatMap { [weak self] (_) -> VoidResultPublisher in
                guard let self = self else {
                    return Just(.failure(ErrorDisplayable(localizedDescription: "No adapter found")))
                        .setFailureType(to: Error.self)
                        .eraseToAnyPublisher()
                }
                return self.createInteraction(interaction: interaction,
                                              context: .curation(curationID: curationID))
            }.eraseToAnyPublisher()
    }
}

private extension NetworkAdapter {
    func saveSelectedAssets(curationId: String, productId: String, assetIds: [String]) -> AnyPublisher<Void, MoyaError> {
        let assetItems = assetIds.map { PatchAsset(id: $0, isSelected: true) }
        let body = PatchCurationBody(items: [PatchProductCurationItem(assets: assetItems, productId: productId)])
        return self.networking.curationControllerPatch(curationId: curationId, patchCurationBody: body)
            .handleEvents(receiveCompletion: { completion in
                switch completion {
                case .failure: break
                case .finished:
                    self.initCurator()
                }
            })
            .map { _ in }
            .eraseToAnyPublisher()
    }

    func getCuratorProductsPlaceholderFieldsPublisher(language: String) -> AnyPublisher<[TemplatePlaceholder], Error> {
        guard let curationId = Self.currentCurationId else {
            return Just([]) // Shouldn't happen
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        return self.networking.curationControllerFindOne(curationId: curationId,
                                                         shopId: Self.currentStoreCode,
                                                         currencyCode: Self.currentCurrencyCode,
                                                         acceptLanguage: language)
        .unwrapDefaultSuccessResponse()
        .map { response -> [TemplatePlaceholder] in
            let templateProducts: [CuratorTemplateProduct] = response.items.map { item in
                var priceStr: String = ""
                var salePriceStr: String?
                if let price = item.price {
                    priceStr = PriceType.getPrice(price: price) ?? ""
                    salePriceStr = PriceType.getPrice(price: price, withDiscount: true)
                } else if let priceRange = item.priceRange {
                    let priceRangeObj = MasterSummary.MasterSummaryPriceRange(max: priceRange.max, min: priceRange.min)
                    priceStr = PriceType.getPrice(priceRange: priceRangeObj) ?? ""
                    salePriceStr = PriceType.getPrice(priceRange: priceRangeObj, withDiscount: true)
                }
                let images: [URL] = item.assets.filter { $0.isSelected && $0.contentType.starts(with: "image/") }.map { $0.url }
                return CuratorTemplateProduct(name: item.name,
                                              price: priceStr,
                                              salePrice: salePriceStr,
                                              description: item.shortDescription,
                                              images: images,
                                              link: URL(string: "https://www.fred.com/en_FR/\(item.productId).html")!)
            }
            return CuratorTemplateParsing.getProductsPlaceholders(products: templateProducts)
        }.eraseToAnyPublisher()
    }
}

extension PHAssetMediaType {
    var mimeType: String? {
        switch self {
        case .video:
            return "video/mp4"
        case .image:
            return "image/jpeg"
        default:
            return nil
        }
    }

    var `extension`: String? {
        switch self {
        case .video:
            return ".mp4"
        case .image:
            return ".jpeg"
        default:
            return nil
        }
    }
}

private func getPayByLinkAction(products: [ProductsDetailsResult.ProductsDetailsResultProducts]) -> ButtonAction? {
    guard Features.manager.isEnabled(.payByLink, defaultValue: true) else {
        return nil
    }
    let sendPaymentLinkButtonTitle = Localization.Keys.curatorActionSendPaymentLinkTitle
    let pblData = PayByLinkData(from: products.compactMap { $0 })
    return ButtonAction(buttonIdentifier: .primary,
                        action: .payByLinkAction(payByLinkData: pblData,
                                                 title: sendPaymentLinkButtonTitle))
}

private func getCuratorShareAction(curation: Curation) -> ButtonAction? {
    let assets = curation.items.map { $0.assets.filter { $0.isSelected }.map { $0.url } }.reduce([], +)
    return ButtonAction(buttonIdentifier: .secondary,
                        action: .curatorShareAction(assets: assets))
}

private extension ProductsDetailsResult.ProductsDetailsResultProducts {
    var product: ProductDetails? {
        switch self {
        case .masterDetails:
            return nil
        case .productDetails(let details):
            return details
        }
    }

    var attributes: ProductDetailAttributes? {
        switch self {
        case .masterDetails(let product): return product.attributes
        case .productDetails(let product): return product.attributes
        }
    }
}

private extension CuratedProductDisplayable {
    init(from item: ProductCurationItem) {
        self.init(id: item.productId,
                  title: item.name,
                  assets: item.assets.filter { $0.isSelected }.map { .image(source: ImageSource.url($0.url)) },
                  properties: item.attributes.map {
            let displayValue = $0.displayValue.isEmpty ? Localization.Strings.notAvailable : $0.displayValue
            return CuratedProductProperty(label: $0.displayName, value: displayValue)
        })
    }
}

extension Template {
    static let localCuratorTemplate = Template(id: "localCuratorTemplate",
                                               name: "Local Curator Template",
                                               languageCode: "en",
                                               subject: "Curator",
                                               preview: "Share curator with a desinged content",
                                               content: getHtml(from: "CuratorTemplate"),
                                               contentType: .html,
                                               skipsFiltering: false)

    static func getHtml(from path: String) -> String {
        let htmlFile = Bundle.main.path(forResource: path, ofType: "html")
        // swiftlint:disable force_try
        return try! String(contentsOfFile: htmlFile!, encoding: String.Encoding.utf8)
    }
}
