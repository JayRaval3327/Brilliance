//
//  TestTemplateSelectionRouter.swift
//  tiffany-clienteling-iosTests
//
//  Created by Bernard on 23.11.23.
//

import MaisonKit

final class TestTemplateSelectionRouter: TemplateSelectionRouter {
    // swiftlint:disable function_parameter_count
    func presentOutreachMessageForm(outreachType: MaisonKit.OutreachType,
                                    assetURLs: [URL],
                                    clientId: String,
                                    recipient: String?,
                                    template: MaisonKit.Template?,
                                    reason: String,
                                    languageCode: String?,
                                    validator: MaisonKit.OutreachValidator?,
                                    onDone: @escaping MaisonKit.OutreachResultClosure) {
        self.presentOutreachMessageForm(outreachType,
                                        assetURLs,
                                        clientId,
                                        recipient,
                                        template,
                                        validator,
                                        onDone)
    }
    // swiftlint:enable function_parameter_count
    func presentLanguageSelection(languages: [TemplateLanguage], selectedLanguageId: TemplateLanguage.ID?, onSelectLanguage: @escaping (TemplateLanguage.ID) -> Void) {
        self._presentLanguageSelection(languages, selectedLanguageId, onSelectLanguage)
    }
    
    func presentReasonsSelection(reasons: [MaisonKit.SelectionListItem], selectedReason: String, onSelectReason: @escaping (String) -> Void) {
        self._presentReasonsSelection(reasons, selectedReason, onSelectReason)
    }
    
    var _presentLanguageSelection: ([TemplateLanguage], TemplateLanguage.ID?, @escaping (TemplateLanguage.ID) -> Void) -> Void = { _, _, _ in
        fatalError("Unimplemented" )
    }
    
    var _presentReasonsSelection: ([MaisonKit.SelectionListItem], String, @escaping (String) -> Void) -> Void = { _, _, _ in
        fatalError("Unimplemented" )
    }
    
    var presentOutreachMessageForm: (OutreachType, [URL], String, String?, Template?, OutreachValidator?, @escaping OutreachResultClosure) -> Void = { _, _, _, _, _, _, _ in
        fatalError("Unimplemented" )
    }
}
