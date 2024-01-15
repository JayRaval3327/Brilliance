//
//  MKLocalized+Fallback.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 25/10/2023.
//

import Foundation
import MaisonKit

func LocalizedString(_ key: String, defaultValue: String? = nil, comment: String) -> String {
    let englishDefault = englishLocalized(key, defaultValue: defaultValue, comment: comment)
    return MKLocalizedString(key, defaultValue: englishDefault, comment: comment)
}

private func englishLocalized(_ key: String, defaultValue: String? = nil, comment: String) -> String {
     // 1. Find out if the dynamic bundle is available and it has the translation we're looking for
    if let bundle = Bundle.englishLocalization {
        var translatedString = NSLocalizedString(key, bundle: bundle, value: defaultValue ?? "", comment: comment)
        // 2. If the translated string from the dynamic bundle is == key then we don't have a translation for this key
        if translatedString == key {
            // 3. Try to translate from the app's bundle
            translatedString = appLocalization(for: key, comment: comment, defaultValue: defaultValue)
        }
        return translatedString
    }
   return appLocalization(for: key, comment: comment, defaultValue: defaultValue)
}

private func appLocalization(for key: String, comment: String, defaultValue: String?) -> String {
    guard let bundle = Bundle.localEnglishLocalization else { return key }
    if let defaultValue {
        return NSLocalizedString(key, bundle: bundle, value: defaultValue, comment: comment)
    } else {
        return NSLocalizedString(key, bundle: bundle, comment: comment)
    }
}

extension Bundle {
    /// The bundle for localization strings
    static var englishLocalization: Bundle? {
        let paths = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)
        let documentsDirectory = paths[0]
        let url = documentsDirectory.appendingPathComponent("Localizations.bundle")
        guard let path = Bundle(url: url)?.path(forResource: "en-US", ofType: "lproj") else {
            return nil
        }
        return Bundle(path: path)
    }
    
    static var localEnglishLocalization: Bundle? {
        guard let path = Bundle.main.path(forResource: "en", ofType: "lproj") else { return nil }
        return Bundle(path: path)
    }
}

/// TODO:
/// Homepage:
/// Loading view
/// Pull to refresh on error
/// Appointments -> show only 2 (but the title will say how many real)
///
