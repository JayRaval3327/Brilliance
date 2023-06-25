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

public extension Tag {

    /// A convenience to create a `Tag` for with the 'icon-mine' image identifier.
    static func rombo(type: TagFactory.DiamondType) -> some View {
        return Tag(icon: .styledImage(identifier: type.icon))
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
    public enum DiamondType: String {
        case full = "fullDiamond"
        case half = "halfDiamond"
        case empty = "emptyDiamond"
    
        var icon: StylistIdentifier {
            switch self {
            case .full:
                return "icon-rombo"
            case .half:
                return "icon-rombo-half"
            case .empty:
                return "icon-rombo-empty"
            }
        }
    }
    
    
    init(from label: ClientLabel) {
        if let diamondType = DiamondType(rawValue: label.value) {
            self.init {
                Tag.rombo(type: diamondType)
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
