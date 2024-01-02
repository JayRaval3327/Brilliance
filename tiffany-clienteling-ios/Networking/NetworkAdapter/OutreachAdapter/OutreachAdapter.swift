// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import MaisonKit
import Combine
import Moya

extension NetworkAdapter: OutreachAdapter, AssetSelectionAdapter, TemplateSelectionAdapter {
    func getReasons() -> AnyPublisher<Result<ReasonSelectionData, ErrorDisplayable>, Error> {
        return networking.templatesControllerFindReasons()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { response in
                let reasons = [.reasonPlaceholder] + response.data.result.reasons.map {
                    SelectionListItem(id: $0.code, title: MKLocalizedString($0.displayName, comment: ""))
                }
                
                return ReasonSelectionData(appLanguage: self.currentAcceptLanguageHeaderValue, reasons: reasons)
            }
    }

    func getAssetLibrary() -> AnyPublisher<Result<AssetsDisplayable, ErrorDisplayable>, Error> {
        return networking.assetsControllerFindAll()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { response in
                return AssetsDisplayable(assets: response.assets.compactMap { asset -> AssetsItem? in
                    guard let urlString = asset.url, let url = URL(string: urlString) else {
                        return nil
                    }
                    let mediaType: ExtendedMediaType = asset.assetType == "image/gif" ? .gif(url: url) : .image(source: .url(url))
                    return AssetsItem(id: urlString, asset: mediaType)
                }, selectedAssetsIds: [])
            }
    }
    
    func getClientOutreachChannels(clientID: String) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> {
        return self.getClientOutreachChannels(clientID: clientID, channelTypes: [.text, .voice])
    }
    
    func createInteraction(interaction: OutreachInteractionCreation) -> VoidResultPublisher {
        return self.createOutreach(interaction: interaction)
    }
    
    func getTemplates(clientId: String) -> AnyPublisher<Result<ExtendedTemplatesDisplayable, ErrorDisplayable>, Error> {
        let templatesPublisher = self.networking.templatesControllerFindAll(category: .outreach)
            .unwrapDefaultSuccessResponse()
        let clientPlaceholderFieldsPublisher = self.getClientPlaceholderFieldsPublisher(clientId: clientId)
        
        return Publishers.Zip(templatesPublisher, clientPlaceholderFieldsPublisher)
            .map { (templatesResponse, clientPlaceholderFields) -> ExtendedTemplatesDisplayable in
                let placeholderFields = clientPlaceholderFields + self.getUserPlaceholderFields()
                let templates = TemplatesDisplayable(templatesResponse.data.result, placeholders: placeholderFields)
                return ExtendedTemplatesDisplayable(templates: templates,
                                                    defaultLanguage: templatesResponse.data.result.outreachLanguageCode)
            }
            .mapToResultViewModel { $0 }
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
                TemplatePlaceholder.replace(placeholder: "{@Store.fullName}", replaceWith: userStore.name)
            ]
        }
        
        if let userSignature = NetworkAdapter.userSignature {
            placeholders += [
                TemplatePlaceholder.replace(placeholder: "{@User.signature}", replaceWith: userSignature)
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

extension SelectionListItem {
    private enum Labels {
        static let selectReasonPlaceholderText = MKLocalizedString("outreach.reasons.placeholder", 
                                                                   defaultValue: "Select reason",
                                                                   comment: "The place holder of the select reason instruction text")
    }
    static let reasonPlaceholder = SelectionListItem(id: "__SELECT_REASON__", title: Labels.selectReasonPlaceholderText)
}

struct ExtendedTemplatesDisplayable {
    let templates: TemplatesDisplayable
    let defaultLanguage: TemplateLanguage?
    
    init(templates: TemplatesDisplayable, defaultLanguage: String) {
        self.templates = templates
        self.defaultLanguage = templates.languages.first(where: { $0.code == defaultLanguage })
    }
}
