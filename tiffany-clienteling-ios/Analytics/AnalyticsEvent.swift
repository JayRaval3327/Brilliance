//
//  AnalyticsEvent.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 13/11/2023.
//

import Foundation
import MaisonKit

struct JewelryBoxViewedEvent: EventType {
    func name(for provider: MaisonKit.ProviderType) -> String? {
        return "clientJewelryBoxViewed"
    }
}
