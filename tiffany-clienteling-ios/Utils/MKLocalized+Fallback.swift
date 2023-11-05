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
    guard let bundle = Bundle.englishLocalization else { return defaultValue ?? key }
    var translatedString = if let defaultValue {
        NSLocalizedString(key, bundle: bundle, value: defaultValue, comment: comment)
    } else {
        NSLocalizedString(key, bundle: bundle, comment: comment)
    }
    if translatedString == key {
        translatedString = appLocalization(for: key, comment: comment, defaultValue: defaultValue)
    }
    return translatedString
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
