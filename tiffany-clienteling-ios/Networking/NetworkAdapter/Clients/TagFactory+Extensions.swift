//
//  TagFactory+Extension.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 20/06/2023.
//

import Foundation
import StylableSwiftUI
import MaisonKitUI
import MaisonKit
import SwiftUI

extension Tag {
    /// A convenience to create a `Tag` with the client's 10K status.
    static func icon10K(type: TagFactory.TenKType) -> some View {
        return Tag(icon: .styledImage(identifier: type.icon))
            .tagStyle(.plainIcon)
    }
    
    static func unassiged(tag: UnassignedTags) -> some View {
        return Tag(icon: .styledImage(identifier: tag.icon))
            .tagStyle(.plainIcon)
    }
}

extension TagStyle where Self == PlainIconTagStyle {
    /// Convenience var to create a new `TagStyle` of type `PlainIconTagStyle`
    static var plainIcon: some TagStyle { return PlainIconTagStyle() }
}

struct PlainIconTagStyle: TagStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.icon?.frame(width: 16, height: 16)
    }
}

extension TagFactory {
    enum TenKType: String {
        case tenK = "fullDiamond"
        case close = "halfDiamond"
        case notClose = "emptyDiamond"
    
        var icon: StylistIdentifier {
            switch self {
            case .tenK:
                return "icon-10k"
            case .close:
                return "icon-close-10k"
            case .notClose:
                return "icon-notclose-10k"
            }
        }
    }
    
    init(from label: ClientLabel) {
        if let type = TenKType(rawValue: label.value) {
            self.init {
                Tag.icon10K(type: type)
            }
        } else {
            self.init(title: MKLocalizedString(label.translationKey, comment: "The translation key for the badge"),
                      style: label.tagStyle)
        }
    }
}

extension ClientLabel {
    var tagStyle: any TagStyle {
        switch type {
        case .primary:
            return .primary
        case .secondary:
            return .secondary
        case .tertiary:
            return .secondary
        case .quarternary:
            return .secondary
        }
    }
}

extension UnassignedTags {
    var icon: StylistIdentifier {
        switch self {
        case .unassigned:
            return "icon-unassigned"
        case .myClient:
            return "icon-my-client"
        case .notMyClient:
            return "icon-else-client"
        }
    }
}
