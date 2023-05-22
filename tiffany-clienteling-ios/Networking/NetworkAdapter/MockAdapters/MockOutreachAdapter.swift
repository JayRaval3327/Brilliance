// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

struct MockOutreachAdapter: OutreachAdapter {
    // swiftlint:disable:next function_body_length
    func getClientOutreachChannels(clientID: String) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> {

        let actions = OutreachSelectionParentEntryItem(item: OutreachSelectionItemDisplayable(icon: .styledImage(identifier: "icon-copy"),
                                                                                              title: "More actions",
                                                                                              tag: nil,
                                                                                              body: nil,
                                                                                              trailingIcon: nil),
                                                       children: [
                                                          OutreachSelectionEntryItem(item: OutreachSelectionItemDisplayable(icon: nil,
                                                                                                                            title: "Custom action 1",
                                                                                                                            tag: nil,
                                                                                                                            body: nil,
                                                                                                                            trailingIcon: nil),
                                                                                     actionType: .actionExecutor(action: {
                                                                                         print("Action 1")
                                                                                     })),
                                                          OutreachSelectionEntryItem(item: OutreachSelectionItemDisplayable(icon: nil,
                                                                                                                            title: "Custom action 2",
                                                                                                                            tag: nil,
                                                                                                                            body: nil,
                                                                                                                            trailingIcon: nil),
                                                                                     actionType: .actionExecutor(action: {
                                                                                         print("Action 2")
                                                                                     }))
                                                       ])

        return Just(.success(OutreachSelectionDisplayable(entries: [
            .email(recipients: ["kerr.miller.ext@lvmh.com"], isPreferred: true),
            .outlook(recipients: ["yonah@balink.net"]),
            .sms(recipients: ["+447464078726", "+34123123123"]),
            .call(recipients: ["+447464078726"]),
            .facetime(recipients: ["+447464078726"]),
            .line(),
            .lineWorks(),
            .whatsapp(recipients: ["+447464078726", "+34657123321"]),
            .wechat(),
            .kakao(),
            .customAction(item: OutreachSelectionItemDisplayable(icon: .styledImage(identifier: "icon-copy"),
                                                                 title: "Custom action",
                                                                 tag: nil,
                                                                 body: nil,
                                                                 trailingIcon: nil),
                          action: .actionExecutor(action: { print("Custom action tapped")})
            ),
            .customAction(item: OutreachSelectionItemDisplayable(icon: .styledImage(identifier: "icon-copy"),
                                                                 title: "Present scene",
                                                                 tag: nil,
                                                                 body: nil,
                                                                 trailingIcon: nil),
                          action: .sceneProvider(sceneFactory: { _ in
                              return AnyScene(scene: EmptyScene())
                          })),
            .customAction(item: OutreachSelectionItemDisplayable(icon: .styledImage(identifier: "icon-copy"),
                                                                 title: "Present route",
                                                                 tag: nil,
                                                                 body: nil,
                                                                 trailingIcon: nil),
                          action: .routeDescriptorProvider(routeDescriptorFactory: { _ in
                              return EmptyRouteDescriptor()
                          })),
            .expandableItem(actions)
        ])))
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }

    func getTemplates(clientId: String) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error> {
        return Just(.success(TemplatesDisplayable(
            templates: [.blankTemplate, .englishHtmlTemplate, .englishTextTemplate, .frenchHtmlTemplate, .spanishTextTemplate],
            languages: [
                TemplateLanguage(code: "en", name: "English"),
                TemplateLanguage(code: "fr", name: "Francais"),
                TemplateLanguage(code: "es", name: "Español"),
                TemplateLanguage(code: "it", name: "Italiano")
            ],
            placeholders: [TemplatePlaceholder.replace(placeholder: "{@Client.name}", replaceWith: clientId)])))
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }

    func createInteraction(interaction: OutreachInteractionCreation) -> VoidResultPublisher {
        return Just(.success(()))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}

private extension Template {
    static var englishHtmlTemplate: Template {
        return Template(id: "html-template-id",
                        name: "HTML Template!",
                        languageCode: "en",
                        subject: "A subject is optional",
                        preview: "This is an HTML template, but only the content is HTML",
                        content: "<html><body><h1>Hello {@Client.name},</h1><p>This is HTML!</p></body></html>",
                        contentType: .html,
                        skipsFiltering: false)
    }

    static var frenchHtmlTemplate: Template {
        return Template(id: "html-template-id-fr",
                        name: "HTML Template!",
                        languageCode: "fr",
                        subject: "Le subject ces't optionale",
                        preview: "This is an HTML template, but only the content is HTML",
                        content: "<html><body><h1>Hola {@Client.name},</h1><p>This is HTML en francaise!</p></body></html>",
                        contentType: .html,
                        skipsFiltering: false)
    }

    static var englishTextTemplate: Template {
        return Template(id: "text-template-id",
                        name: "Template!",
                        languageCode: "en",
                        subject: "A subject is optional",
                        preview: "This is a text template",
                        content: "Hello {@Client.name},\nThis is not HTML!",
                        contentType: .text,
                        skipsFiltering: false)
    }

    static var spanishTextTemplate: Template {
        return Template(id: "text-template-id-es",
                        name: "Plantilla en español",
                        languageCode: "es",
                        subject: "Este es el título",
                        preview: "El mejor desayuno del mundo: churros con chocolate.",
                        content: "Hola {@Client.name},\nY al que no le gusten los churros que se aguante.",
                        contentType: .text,
                        skipsFiltering: false)
    }
}
