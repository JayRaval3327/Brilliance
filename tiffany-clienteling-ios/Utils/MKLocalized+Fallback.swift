//
//  MKLocalized+Fallback.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 25/10/2023.
//

import Foundation
import MaisonKit

func MKLocalizedStringEnglishFallBack(_ key: String, defaultValue: String? = nil, comment: String) -> String {
    return MKLocalizedString(key,
                             defaultValue: englishLocalized(key, defaultValue: defaultValue, comment: comment),
                             comment: comment)
}

private func englishLocalized(_ key: String, defaultValue: String? = nil, comment: String) -> String {
     // 1. Find out if the dynamic bundle is available and it has the translation we're looking for
    if let bundle = Bundle.englishLocalization {
        var translatedString = NSLocalizedString(key, bundle: bundle, value: defaultValue ?? "", comment: comment)
        // 2. If the translated string from the dynamic bundle is == key then we don't have a translation for this key
        if translatedString == key {
            // 3. Try to translate from the app's bundle
            return appLocalization(for: key, comment: comment, defaultValue: defaultValue)
        }
    }
   return appLocalization(for: key, comment: comment, defaultValue: defaultValue)
}

private func appLocalization(for key: String, comment: String, defaultValue: String?) -> String {
    guard let bundle = Bundle.localEnglishLocalization else { return key }
    return if let defaultValue {
        NSLocalizedString(key, bundle: bundle, value: defaultValue, comment: comment)
    } else {
        NSLocalizedString(key, bundle: bundle, comment: comment)
    }
}

extension Bundle {
    /// The bundle for localization strings
    static var englishLocalization: Bundle? {
        let paths = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)
        let documentsDirectory = paths[0]
        let url = documentsDirectory.appendingPathComponent("Localizations.bundle")
        let path = Bundle(url: url)?.path(forResource: "en-US", ofType: "lproj")
        return if let path {
            Bundle(path: path)
        } else { nil }
    }
    
    static var localEnglishLocalization: Bundle? {
        let path = Bundle.main.path(forResource: "en", ofType: "lproj")
        return if let path {
            Bundle(path: path)
        } else { nil }
    }
}

/// TODO:
/// Homepage:
/// Loading view
/// Pull to refresh on error
/// Appointments -> show only 2 (but the title will say how many real)
///
