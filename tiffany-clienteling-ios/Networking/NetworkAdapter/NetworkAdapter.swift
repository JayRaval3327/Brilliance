// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import MaisonKitAuth
import StylableSwiftUI
import Alamofire

/// A class like this must be implemented by every client of the library
final class NetworkAdapter {
    let networking: MaisonKitNetworking
    var cancellables = Set<AnyCancellable>()
    
    let widgetsStore = AdapterStore<Widgets>()
    let allAppointmentsStore = AdapterStore<[AppointmentEventDetail]>()
    let appointmentDetailsStore = IdentifiedAdapterStore<AppointmentEventDetail, String>()
    let clientDetailsStore = IdentifiedAdapterStore<ClientDetails, String>()
    let clientHeaderStore = IdentifiedAdapterStore<ClientHeader, String>()
    let clientIsUnassignedStore = IdentifiedAdapterStore<Bool, String>()
    let clientTimelineStore = IdentifiedAdapterStore<ClientTimelineV3, String>()
    let clientNotesAndPreferencesStore = IdentifiedAdapterStore<ClientPreferences, String>()
    let clientListFormschemeStore = IdentifiedAdapterStore<ClientListsFormsJSendSuccess, String>()
    let clientOpportunitiesStore = IdentifiedAdapterStore<ClientOpportunities, String>()
    let clientOpportunityProductsStore = IdentifiedAdapterStore<OpportunityProducts, String>()
    let clientListStore = IdentifiedAdapterStore<ClientListJSendSuccess, String>()
    let dashboardStore = IdentifiedAdapterStore<DashboardsV2, String>()
    var clientListStatusTask: Task<Void, Never>?
    var appointmentsWidgetSubject = CurrentValueSubject<ResultState<MaisonKit.AppointmentsWidget, ErrorDisplayable>, Never>(.waiting)
    var KPIsWidgetSubject = CurrentValueSubject<ResultState<KPIWidget, ErrorDisplayable>, Never>(.waiting)
    var newsWidgetSubject = CurrentValueSubject<ResultState<MaisonKit.NewsWidget, ErrorDisplayable>, Never>(.waiting)

    enum NetworkLabels {
        static let generalServerError = MKLocalizedString("general-server-error", comment: "General server error to show")
    }

    private enum Constants {
        static let currencyCodeKey = "UserDefaultsCurrencyCodeKey"
        static let storeCodeKey = "UserDefaultsStoreCodeKey"
        static let userSignatureKey = "UserDefaultsUserSignatureKey"
    }

    static var currentCurrencyCode: String? {
        get {
            UserDefaults.standard.string(forKey: Constants.currencyCodeKey)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: Constants.currencyCodeKey)
        }
    }

    static var currentStoreCode: String? {
        get {
            UserDefaults.standard.string(forKey: Constants.storeCodeKey)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: Constants.storeCodeKey)
        }
    }
    
    static var userSignature: String? {
        get {
            UserDefaults.standard.string(forKey: Constants.userSignatureKey)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: Constants.userSignatureKey)
        }
    }

    var currentAcceptLanguageHeaderValue: String {
        // The LVMH API only accepts these languages,
        // so we map the preferred localization to the first one that we find
        let acceptedLanguages = ["en", "fr", "es", "de", "it", "ja", "ko", "zh-CN", "zttw", "zht"]
        let preferredLocalization = Bundle.main.preferredLocalizations.compactMap { localization -> String? in
            if localization.lowercased() == "zh-hans" {
                return "zttw"
            }
            if localization.lowercased() == "zh-cn" || localization.lowercased() == "zh-hant" {
                return "zht"
            }
            let language = localization.contains("-") ? String(localization.split(separator: "-")[0]) : localization
            if acceptedLanguages.contains(language) {
                return localization
            }
            return nil
        }.first ?? "en"
        return preferredLocalization
    }

    final class var defaultSession: Session {
        let configuration = URLSessionConfiguration.default
        configuration.headers = .default
        let retryableHTTPMethods = RetryPolicy.defaultRetryableHTTPMethods.union([.post])
        return Session(configuration: configuration,
                       delegate: RedirectingSessionDelegate(statusCodes: [503]),
                       startRequestsImmediately: false,
                       interceptor: .retryPolicy(retryableHTTPMethods: retryableHTTPMethods))
    }

    init() {
        self.networking = MaisonKitNetworking(tokenRefresher: AuthTokenRefresher(tokenRefreshAdapter: MaisonKitAuth.refreshToken),
                                              session: NetworkAdapter.defaultSession)
    }
}

let iconsByFieldApiName: [String: StylistIdentifier] = [
    "lastPurchaseDate": StylistIdentifier("icon-cart"),
    "lastContactDate": StylistIdentifier("icon-last-contact"),
    "advisor": StylistIdentifier("icon-associate"),
    "cart": StylistIdentifier("icon-cart"),
    "store": StylistIdentifier("icon-location"),
    "outreachTemplate": StylistIdentifier("icon-template"),
    "productShare": StylistIdentifier("icon-cart"),
    "newsletter": StylistIdentifier("icon-newsletter"),
    "timespan": StylistIdentifier("icon-calendar"),
    "team": StylistIdentifier("icon-team")
]

let titleByFieldApiName: [String: String] = [
    "lastPurchaseDate": MKLocalizedString("client-list.subtitle.last-purchase-date", comment: "The last purchase date subtitle"),
    "lastContactDate": MKLocalizedString("client-list.subtitle.last-contact-date", comment: "The last contact date subtitle"),
    "advisor": MKLocalizedString("client-list.subtitle.advisor", comment: "The advisor subtitle"),
    "cart": MKLocalizedString("client-list.subtitle.cart", comment: "The cart subtitle"),
    "store": MKLocalizedString("client-list.subtitle.store", comment: "The store subtitle"),
    "outreachTemplate": MKLocalizedString("client-list.subtitle.outreach-template", comment: "The outreach template subtitle"),
    "productShare": MKLocalizedString("client-list.subtitle.product-share", comment: "The product share subtitle"),
    "newsletter": MKLocalizedString("client-list.subtitle.newsletter", comment: "The newsletter subtitle"),
    "timespan": MKLocalizedString("client-list.subtitle.timespan", comment: "The timespan subtitle"),
    "team": MKLocalizedString("client-list.subtitle.team", comment: "The team subtitle"),
    "mainStoreName": MKLocalizedString("client-list.subtitle.store", comment: "The store subtitle")
]
