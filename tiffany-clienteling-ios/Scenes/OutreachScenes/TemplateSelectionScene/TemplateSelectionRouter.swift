// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import MaisonKit

/// The router for the template selection scene
protocol TemplateSelectionRouter {

    /// Presents the language selection scene
    /// - Parameters:
    ///   - languages: Languages available for the templates
    ///   - selectedLanguageId: Id of current selected language, might be nil
    ///   - onSelectLanguage: Closure invoked when a language is selected
    func presentLanguageSelection(languages: [TemplateLanguage],
                                  selectedLanguageId: TemplateLanguage.ID?,
                                  onSelectLanguage: @escaping (TemplateLanguage.ID) -> Void)
    
    func presentReasonsSelection(reasons: [SelectionListItem],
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
                                    languageCode: String?,
                                    validator: OutreachValidator?,
                                    onDone: @escaping OutreachResultClosure)
    // swiftlint:enable function_parameter_count
}

final class DefaultTemplateSelectionRouter: Router<TemplateSelectionViewController>, TemplateSelectionRouter {
    
    enum Lables {
        static let languageNavigationBartitle = MKLocalizedStringEnglishFallBack("outreach.languages.navigationBar.title",
                                                          comment: "Title for the 'Select language' screen in outreach")
        
        static let reasonNavigationBarTitle = MKLocalizedStringEnglishFallBack("outreach-selection.reason.navigation-bar.title",
                                       comment: "Title shown in the navigation bar of the outreach selection screen")
        
        static let languageDoneTitle = MKLocalizedStringEnglishFallBack("outreach.languages.navigationBar.trailing.button.done.title",
                                                     comment: "The text to show for the sort done button in client lists")
        
        static let reasonDoneTitle = MKLocalizedStringEnglishFallBack("outreach.reasons.navigationBar.trailing.button.done.title",
                                                     comment: "The text to show for the sort done button in client lists")
    }
    
    func presentLanguageSelection(languages: [TemplateLanguage],
                                  selectedLanguageId: TemplateLanguage.ID?,
                                  onSelectLanguage: @escaping (TemplateLanguage.ID) -> Void) {
        
        let items = languages.map { SelectionListItem(id: $0.id, title: $0.name) }
        let scene = SelectionListScene.singleSelectionListScene(items: items,
                                       selection: selectedLanguageId,
                                                                title: Lables.languageNavigationBartitle,
                                                                doneButtonTitle: Lables.languageDoneTitle) { controller, selectedLanguageID in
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
                                    languageCode: String?,
                                    validator: OutreachValidator?,
                                    onDone: @escaping OutreachResultClosure) {
        let controller = self.factory.createViewController(OutreachMessageFormScene(outreachType: outreachType,
                                                                                    assetURLs: assetURLs,
                                                                                    clientId: clientId,
                                                                                    recipient: recipient,
                                                                                    template: template,
                                                                                    reason: reason,
                                                                                    languageCode: languageCode,
                                                                                    validator: validator,
                                                                                    onDone: onDone))
        self.push(controller)
    }
    
    func presentReasonsSelection(reasons: [SelectionListItem], selectedReason: String, onSelectReason: @escaping (String) -> Void) {
        let scene = SelectionListScene.singleSelectionListScene(items: reasons,
                                                                selection: selectedReason,
                                                                title: Lables.reasonNavigationBarTitle,
                                                                doneButtonTitle: Lables.reasonDoneTitle) { controller, selectedReason in
            controller.navigationController?.popViewController(animated: true)
            if let selectedReason {
                onSelectReason(selectedReason)
            }
        }
        let controller = self.factory.createViewController(scene)
        self.push(controller)
        
    }
}
