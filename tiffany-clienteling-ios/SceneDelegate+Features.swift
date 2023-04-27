// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import FirebaseRemoteConfig
import MaisonKit

extension SceneDelegate {
    func setupFeatureFlags() {
        let remoteConfig = RemoteConfig.remoteConfig()
        let settings = RemoteConfigSettings()
        #if DEBUG
        settings.minimumFetchInterval = 0
        #else
        settings.minimumFetchInterval = 3600
        #endif
        remoteConfig.configSettings = settings

        remoteConfig.fetchAndActivate { status, error in
            guard status != .error else {
                return
            }
            let isPayByLinkEnabled = remoteConfig.configValue(forKey: "pay_by_link")
            let isCuratorEnabled = remoteConfig.configValue(forKey: "curator")
            let isBookAnAppointmentEnabled = remoteConfig.configValue(forKey: "book_an_appointment")
            let isScanBarcodeEnabled = remoteConfig.configValue(forKey: "catalog_scan_barcode")
            let isDisplayAllProductsButtonEnabled = remoteConfig.configValue(forKey: "catalog_display_all_products_button")
            let isNotificationCenterEnabled = remoteConfig.configValue(forKey: "notification_center")
            let isEditClientEnabled = remoteConfig.configValue(forKey: "edit_client")
            let isCreateClientEnabled = remoteConfig.configValue(forKey: "create_client")
            let isRealtimeLocalizationsEnabled = remoteConfig.configValue(forKey: "realtime_localizations")

            Features.manager.addFeatureFlag(Flag(name: .payByLink, isEnabled: isPayByLinkEnabled.boolValue))
            Features.manager.addFeatureFlag(Flag(name: .productCurator, isEnabled: isCuratorEnabled.boolValue))
            Features.manager.addFeatureFlag(Flag(name: .bookAnAppointment, isEnabled: isBookAnAppointmentEnabled.boolValue))
            Features.manager.addFeatureFlag(Flag(name: .scanBarcode, isEnabled: isScanBarcodeEnabled.boolValue))
            Features.manager.addFeatureFlag(Flag(name: .displayAllProductsButton, isEnabled: isDisplayAllProductsButtonEnabled.boolValue))
            Features.manager.addFeatureFlag(Flag(name: .notificationCenter, isEnabled: isNotificationCenterEnabled.boolValue))
            Features.manager.addFeatureFlag(Flag(name: .editClient, isEnabled: isEditClientEnabled.boolValue))
            Features.manager.addFeatureFlag(Flag(name: .createClient, isEnabled: isCreateClientEnabled.boolValue))
            Features.manager.addFeatureFlag(Flag(name: .enableTimelinePublisherRefreshFromImplementation, isEnabled: true))
            Features.manager.addFeatureFlag(Flag(name: .realtimeLocalizations, isEnabled: isRealtimeLocalizationsEnabled.boolValue))
        }
    }
}
