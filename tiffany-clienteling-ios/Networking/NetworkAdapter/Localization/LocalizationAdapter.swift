// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

extension NetworkAdapter: LocalizationAdapter {
    func fetchLocalization() -> AnyPublisher<[LocalizationFiles], ErrorDisplayable> {
        // MaisonKit requests localizations when the app comes to the foreground, but we can't
        // get the latest localizations unless we are logged in, so return a failure if we are
        // not logged in
        guard SceneDelegate.hasAllLoginRequirements else {
            return Fail(error: ErrorDisplayable(localizedDescription: MKLocalizedString("localizations.not-logged-in.title",
                                                                                        comment: "An error to return when we request localizations but we are not logged in")))
            .eraseToAnyPublisher()
        }
        return self.networking.translationsControllerFindAll()
            .unwrapDefaultSuccessResponse()
            .mapToViewModel { result in
                result.translations.map { translation in
                    LocalizationFiles(languageCode: translation.lang,
                                      singularDict: Dictionary(translation.translations.map { ($0.key, $0.value) }, uniquingKeysWith: { (_, last) in last }),
                                      pluralDict: translation.plurals.map { LocalizationEntry(key: $0.key,
                                                                                              format: "%#@items@",
                                                                                              variables: [LocalizationVariable(key: "items",
                                                                                                                               valueType: .integer,
                                                                                                                               zero: $0.values.zero,
                                                                                                                               one: $0.values.one,
                                                                                                                               two: $0.values.two,
                                                                                                                               few: $0.values.few,
                                                                                                                               many: $0.values.few,
                                                                                                                               other: $0.values.other
                                                                                                                              )])
                    })
                }
            }
    }
    
    func updateCurrentLanguage(language: String) async throws {
        return try await self.networking.usersControllerUpdateUserLanguage(language: language)
            .unwrapDefaultSuccessResponse()
            .getAsync()
    }
}
