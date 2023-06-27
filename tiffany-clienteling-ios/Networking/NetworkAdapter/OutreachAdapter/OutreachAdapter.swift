// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import MaisonKit
import Combine
import Moya

final class MockData {
    static func getMockImages() -> [URL] {
        return [
            "https://i.postimg.cc/gjR5gS5B/Rectangle-14.png",
            "https://i.postimg.cc/hjXNdP0n/Rectangle-15.png",
            "https://i.postimg.cc/Sxq0v4mL/Rectangle-16.png",
            "https://i.postimg.cc/nLcyn1jC/Rectangle-17.png",
            "https://i.postimg.cc/YSnJ0mY8/Rectangle-18.png",
            "https://i.postimg.cc/w38239ww/Rectangle-19.png",
            "https://i.postimg.cc/50DTqdPC/Rectangle-20.png",
            "https://i.postimg.cc/sgcFFL2k/Rectangle-21.png",
            "https://i.postimg.cc/vH5FhTwH/Rectangle-22.png",
            "https://i.postimg.cc/ryB25WbP/Rectangle-23.png",
            "https://i.postimg.cc/59YMHpPz/Rectangle-24.png",
            "https://i.postimg.cc/hv7MSX1J/Rectangle-25.png"
        ]
            .map { URL(string: $0)! }
    }
    
    static func getMockAssets() -> [URL] {
        return [
            "https://i.postimg.cc/Pr2DJm2B/Rectangle-14.png",
            "https://i.postimg.cc/XvTd34Qq/Rectangle-15.png",
            "https://i.postimg.cc/SRGMW8qY/Rectangle-16.png",
            "https://i.postimg.cc/6QG4MFtX/Rectangle-17.png",
            "https://i.postimg.cc/Hsp5TS4w/Rectangle-18.png",
            "https://i.postimg.cc/nhhvGdXF/Rectangle-19.png",
            "https://i.postimg.cc/d1rdVpxB/Rectangle-20.png",
            "https://i.postimg.cc/K8ptqnTn/Rectangle-21.png",
            "https://i.postimg.cc/Vvwtr4yc/Rectangle-22.png",
            "https://i.postimg.cc/y6hc4q96/Rectangle-23.png",
            "https://i.postimg.cc/HLJXfV0F/Rectangle-24.png",
            "https://i.postimg.cc/ZKZPCYZy/Rectangle-25.png"

        ]
            .map { URL(string: $0)! }
    }
}

extension NetworkAdapter: OutreachAdapter, CustomOutreachAdapter {

    func getAssetLibrary() -> AnyPublisher<Result<ChooseAssetsDisplayable, ErrorDisplayable>, Error> {
        return networking.assetsControllerFindAll()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { response in
                let urls = MockData.getMockAssets()
                return ChooseAssetsDisplayable(assets: urls.map { ChooseAssetsItem(id: $0.absoluteString, asset: .image(source: .url($0))) },
                                               selectedAssetsIds: [])
//                return ChooseAssetsDisplayable(assets: response.assets.compactMap { asset -> ChooseAssetsItem? in
//                    guard let urlString = asset.url, let url = URL(string: urlString) else {
//                        return nil
//                    }
//                    return ChooseAssetsItem(id: urlString, asset: .image(source: .url(url)))
//                }, selectedAssetsIds: [])
            }
            
    }
    
    func getClientOutreachChannels(clientID: String) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> {
        return self.getClientOutreachChannels(clientID: clientID, channelTypes: [.text, .voice])
    }

    func createInteraction(interaction: OutreachInteractionCreation) -> VoidResultPublisher {
        return self.createOutreach(interaction: interaction)
    }

    func getTemplates(clientId: String) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error> {
        let templatesPublisher = self.networking.templatesControllerFindAll(category: .outreach)
            .unwrapDefaultSuccessResponse()
        let clientPlaceholderFieldsPublisher = self.getClientPlaceholderFieldsPublisher(clientId: clientId)

        return Publishers.Zip(templatesPublisher, clientPlaceholderFieldsPublisher)
            .map { (templatesResponse, clientPlaceholderFields) -> TemplatesDisplayable in
                let placeholderFields = clientPlaceholderFields + self.getUserPlaceholderFields()
                return TemplatesDisplayable(templatesResponse.data.result, placeholders: placeholderFields)
            }
            .mapToResultViewModel { $0 }
    }

    func getClientPlaceholderFieldsPublisher(clientId: String) -> AnyPublisher<[TemplatePlaceholder], Error> {
        return self.networking.clientsControllerFindDetailsOne(clientId: clientId)
            .unwrapDefaultSuccessResponse()
            .map { details in
                let clientFields = details.data.result.clientDetails.map { $0.items }.reduce( [], +)
                return clientFields.map {
                    TemplatePlaceholder.replace(placeholder: "{@Client.\($0.apiName)}",
                                                replaceWith: MaisonKit.TypedValue(from: $0).toString())
                }
            }
            .eraseToAnyPublisher()
    }

    func getUserPlaceholderFields() -> [TemplatePlaceholder] {
        guard let user = MaisonKitUser.currentLoggedInUser else {
            return []
        }
        var placeholders = user.displayFields?.map {
            TemplatePlaceholder.replace(placeholder: "{@User.\($0.id)}", replaceWith: $0.value.toString())
        } ?? []
        if let userStore = user.store {
            placeholders += [
                TemplatePlaceholder.replace(placeholder: "{@Store.Name}", replaceWith: userStore.name)
            ]
        }

        return placeholders
    }
}

extension ClientOutreachChannel.ClientOutreachChannelSupportedTemplateTypes {
    var asTemplateContentType: Template.ContentType {
        switch self {
        case .html:
            return .html
        case .text:
            return .text
        }
    }
}

extension TemplatesDisplayable {
    init(_ templateResponse: OutreachTemplates, placeholders: [TemplatePlaceholder] = [], localTemplates: [Template] = []) {
        var templates = templateResponse.templates.map {
            Template(
                id: $0.id,
                name: $0.name,
                languageCode: $0.languageCode,
                subject: $0.subject,
                preview: $0.preview,
                content: $0.content,
                contentType: Template.ContentType(type: $0.type)
            )
        }
        templates = localTemplates + templates
        templates.insert(.blankTemplate, at: 0)
        var languages = templateResponse.languages.map {
            TemplateLanguage(code: $0.code, name: $0.displayName)
        }
        languages.insert(.allLanguages, at: 0)
        self.init(templates: templates, languages: languages, placeholders: placeholders)
    }
}

extension Template.ContentType {
    init(type: OutreachTemplatesContent.OutreachTemplatesContentType) {
        switch type {
        case .html:
            self = .html
        case .text:
            self = .text
        }
    }
}
