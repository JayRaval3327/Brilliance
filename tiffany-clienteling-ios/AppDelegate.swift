//  Copyright (c) 2020 LVMH. All rights reserved.

import UIKit
import MaisonKit
import MaisonKitAuth
import SwiftUI
import Firebase
import Biodag
import Combine

@UIApplicationMain
final class AppDelegate: UIResponder, UIApplicationDelegate {

    private let networkAdapter = NetworkAdapter()
    @AppStorage("fcmToken") private var firebaseNotificationToken: String?
    @AppStorage("currentLanguageKey") private var currentLanguage: String?

    private lazy var dependencies = DependencyResolver {
        Module { self.networkAdapter as ClientsAdapter }
        Module { self.networkAdapter as UserAdapter }
        Module { self.networkAdapter as OutreachAdapter }
        Module { self.networkAdapter as AssetSelectionAdapter }
        Module { self.networkAdapter as ClientListAdapter }
        Module { self.networkAdapter as Client360Adapter }
        Module { self.networkAdapter as JewelryBoxAdapter }
        Module { self.networkAdapter as ClientListAdapter }
        Module { self.networkAdapter as SettingsAdapter }
        Module { self.networkAdapter as Client360DetailsAdapter }
        Module { self.networkAdapter as OpportunitiesAdapter }
        Module { self.networkAdapter as TransactionAdapter }
        Module { self.networkAdapter as LocalizationAdapter }
        Module { self.networkAdapter as ClientAddressBookAdapter }
        Module { self.networkAdapter as DashboardAdapter }
        Module { self.networkAdapter as AppointmentsAdapter }
        Module { self.networkAdapter as DashboardRefreshing }
        Module { self.networkAdapter as TemplateSelectionAdapter }
        Module { self.networkAdapter as HomeAdapter }
        Module { self.networkAdapter as TimelineClientEventAdapter }
        Module { self.networkAdapter as OfflineInteractionAdapter }
        Module(scope: .singleton) { MockCreateClientAdapter() as CreateClientAdapter }
        Module(scope: .singleton) { LoadableClientListStore() as LoadableClientListStoring }
        Module(scope: .singleton) { DisabledNotificationAdapter() as NotificationsAdapter }
    }

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        if isRunningTests() || isRunningPreviews() {
            return true
        }

        Server.selected = {
            if Config.default.environment == "dev" { return .development }
            if Config.default.environment == "staging" { return .staging }
            return .production
        }()

        self.dependencies.build()
        FirebaseApp.configure()
        Crashlytics.setMaisonKitKeysAndValues()
        Analytics.register(provider: ConsoleProvider())
        Analytics.register(provider: FirebaseProvider())
        self.setFeatureFlags()
        self.updateCurrentLanguageIfNeeded()
        Localization.setup()
        
        // Set up notifications registration
        Messaging.messaging().delegate = self

        return true
    }

    private func setFeatureFlags() {
        Features.manager.addFeatureFlag(Flag(name: .realtimeLocalizations, isEnabled: true))
        Features.manager.addFeatureFlag(Flag(name: .showClientAwareness, isEnabled: true))
        Features.manager.addFeatureFlag(Flag(name: .appointments, isEnabled: true))
        Features.manager.addFeatureFlag(Flag(name: .appointmentAttendanceRecording, isEnabled: true))
        let createEditClientEnabled = Config.default.environment == "develop"
        Features.manager.addFeatureFlag(Flag(name: .createClient, isEnabled: createEditClientEnabled))
        Features.manager.addFeatureFlag(Flag(name: .editClientWizard, isEnabled: createEditClientEnabled))
        Grants.manager.addGrant(.bookAnAppointment)
    }

    func application(_ application: UIApplication,
                     configurationForConnecting connectingSceneSession: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
}

extension AppDelegate: MessagingDelegate {

    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().token { [weak self] token, _ in
            guard let token else { return }
            self?.updateRegistrationToken(fcmToken: token)
        }
    }

    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        guard let fcmToken, UIApplication.shared.isRegisteredForRemoteNotifications else { return }
        self.updateRegistrationToken(fcmToken: fcmToken)
    }

    private func updateRegistrationToken(fcmToken: String) {
        guard fcmToken != self.firebaseNotificationToken else { return }
        Task { [weak self] in
            do {
                try await self?.networkAdapter.registerForNotifications(token: fcmToken).getAsync()
                self?.firebaseNotificationToken = fcmToken
            } catch {
                UIApplication.shared.unregisterForRemoteNotifications()
                self?.firebaseNotificationToken = nil
            }
        }
    }
}

extension AppDelegate {
    private func updateCurrentLanguageIfNeeded() {
        let currentLanguage = Bundle.main.preferredLocalizations.first?.lowercased()
        guard currentLanguage != self.currentLanguage else { return }
        Task {
            guard let currentLanguage else { return }
            do {
                try await self.networkAdapter.updateCurrentLanguage(language: currentLanguage)
                self.currentLanguage = currentLanguage
            } catch {
                print(error)
            }
        }
    }
}

extension FlagName {
    static let appointmentAttendanceRecording: FlagName = "appointmentAttendanceRecording"
}
