//
//  LocalizationOverride.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 10/07/2023.
//

import Foundation
import MaisonKit

/// This struct is just for the localization script to add the localization that already exist in IS, to our localizable file.
/// If you want to override a localization that exists in IS, just copy the declaration here, and run this script
/// `./scripts/localize.py "tiffany-clienteling-ios/Supporting Files/en.lproj/Localizable.strings" "./tiffany-clienteling-ios" --verbose`
/// in terminal, then in Localizable file change to your translation.
struct LocalizationOverride {
    static let clientListsTitle = MKLocalizedString("client-lists.navigationBar.title",
                                                    comment: "The title of the client lists screen")
    static let specialDateTitle = MKLocalizedString("client360.timeline.important-date.title",
                                                    comment: "The default title to show on the timeline item for an important date")
    
}
