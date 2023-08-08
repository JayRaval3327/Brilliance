// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import MaisonKit

/// The router for the template selection scene
public protocol TemplateSelectionRouter {

    /// Presents the language selection scene
    /// - Parameters:
    ///   - languages: Languages available for the templates
    ///   - selectedLanguageId: Id of current selected language, might be nil
    ///   - onSelectLanguage: Closure invoked when a language is selected
    func presentLanguageSelection(languages: [TemplateLanguage],
                                  selectedLanguageId: TemplateLanguage.ID?,
                                  onSelectLanguage: @escaping (TemplateLanguage.ID) -> Void)
    
    func presentReasonsSelection(reasonsDisplayable: ReasonsDisplayable,
                                  selectedReason: String,
                                  onSelectReason: @escaping (String) -> Void)

    // swiftlint:disable function_parameter_count
    /// Present the outreach message form scene
    /// - Parameters:
    ///   - outreachType: The type of the outreach
    ///   - assetURLs: The assets to share
    ///   - clientId: The id of the client for the outreach
    ///   - recipient: The recipient for the outreach
    ///   - template: The template selected
    ///   - validator: A validator for the message that will be written, might be nil
    ///   - onDone: Closure invoked when the outreach will finish
    func presentOutreachMessageForm(outreachType: OutreachType,
                                    assetURLs: [URL],
                                    clientId: String,
                                    recipient: String?,
                                    template: Template?,
                                    reason: String,
                                    validator: OutreachValidator?,
                                    onDone: @escaping OutreachResultClosure)
    // swiftlint:enable function_parameter_count
}

final class DefaultTemplateSelectionRouter: Router<TemplateSelectionViewController>, TemplateSelectionRouter {
    func presentLanguageSelection(languages: [TemplateLanguage],
                                  selectedLanguageId: TemplateLanguage.ID?,
                                  onSelectLanguage: @escaping (TemplateLanguage.ID) -> Void) {
//        let scene = self.factory.retrieveScene(with: LanguageSelectionRouteDescriptor(
//            languages: languages,
//            selectedLanguageId: selectedLanguageId,
//            onSelectLanguage: onSelectLanguage
//        ))
//        let controller = self.factory.createViewController(scene)
//        self.push(controller)
        
        let title = MKLocalizedString("outreach.languages.navigationBar.title",
                                                          comment: "Title for the 'Select language' screen in outreach")
        let items = languages.map { SelectionListItem(id: $0.id, title: $0.name) }
        let scene = SelectionListScene.singleSelectionListScene(items: items,
                                       selection: selectedLanguageId,
                                       title: title,
                                       doneButtonTitle: "Done"){ controller, selectedLanguageID in
            controller.navigationController?.popViewController(animated: true)
            if let selectedLanguageID {
                onSelectLanguage(selectedLanguageID)
            }
        }

        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }

    // swiftlint:disable:next function_parameter_count
    func presentOutreachMessageForm(outreachType: OutreachType,
                                    assetURLs: [URL],
                                    clientId: String,
                                    recipient: String?,
                                    template: Template?,
                                    reason: String,
                                    validator: OutreachValidator?,
                                    onDone: @escaping OutreachResultClosure) {
        let controller = self.factory.createViewController(OutreachMessageFormScene(outreachType: outreachType,
                                                                                    assetURLs: assetURLs,
                                                                                    clientId: clientId,
                                                                                    recipient: recipient,
                                                                                    template: template,
                                                                                    reason: reason,
                                                                                    validator: validator,
                                                                                    onDone: onDone))
        self.push(controller)
    }
    
    func presentReasonsSelection(reasonsDisplayable: ReasonsDisplayable, selectedReason: String, onSelectReason: @escaping (String) -> Void) {

        let title =  MKLocalizedString("outreach-selection.navigation-bar.title",
                                       comment: "Title shown in the navigation bar of the outreach selection screen")
        let items = reasonsDisplayable.reasons.map { SelectionListItem(id: $0.code, title: $0.displayName) }
        let scene = SelectionListScene.singleSelectionListScene(items: items,
                                                                selection: selectedReason,
                                                                title: title,
                                                                doneButtonTitle: "Done") { controller, selectedReason in
            controller.navigationController?.popViewController(animated: true)
            if let selectedReason {
                onSelectReason(selectedReason)
            }
        }
        let controller = self.factory.createViewController(scene)
        self.push(controller)
        
    }
}
