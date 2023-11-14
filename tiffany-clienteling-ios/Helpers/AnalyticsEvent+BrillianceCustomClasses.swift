//
//  AnalyticsEvent+BrillianceCustomClasses.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-11-13.
//

import Foundation
import MaisonKit

struct AddProductOpportunityViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "addProductOpportunityViewed"
    }
}

struct OpportunitiesViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "opportunitiesViewed"
    }
}

struct OpportunitiyProductViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "opportunityProductViewed"
    }
}

struct OpportunitiyDetailsViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "opportunityDetailsViewed"
    }
}

struct OpportunitiyFormViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "opportunityFormViewed"
    }
}

struct OpportunitiyProductDetailsViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "opportunityProductDetailsViewed"
    }
}

struct OutreachAssetSelectionViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "outreachAssetSelectionViewed"
    }
}

struct OutreachMessageViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "outreachMessageViewed"
    }
}

struct TemplateSelectionViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "templateSelectionViewed"
    }
}

struct LanguageSelectionViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "languageSelectionViewed"
    }
}

struct SMSComposerViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "smsComposerViewed"
    }
}

struct JewelryBoxViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "jewelryBoxViewed"
    }
}

struct JewelryFilterViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "jewelryBoxFilterViewed"
    }
}

struct NotesAndPreferencesViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "notes&PreferencesViewed"
    }
}

struct NotesAndPreferencesTabViewedEvent: EventType {
    func name(for provider: ProviderType) -> String? {
        return "notes&PreferencesTabViewed"
    }
}

struct JewelryFilteredEvent: EventType {

    var filterStartDate: Date?
    var filterEndDate: Date?

    func name(for provider: ProviderType) -> String? {
        return "jewelryBoxFiltered"
    }

    func parameters(for provider: ProviderType) -> [String: Any?]? {
        return ["filterStartDate": self.filterStartDate, "filterEndDate": self.filterEndDate]
    }
}
