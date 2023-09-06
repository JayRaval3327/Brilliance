//
//  DashboardRefresher.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 23/08/2023.
//

import Foundation
import StylableSwiftUI
import MaisonKit
import Biodag
import SwiftUI

class DashboardRefresher {
    weak var controller: StylableNavigationController?
    @Inject private var dashboardRefresher: DashboardRefreshing
    private let stylist: Stylist
    private var task: Task<Void, Never>?

    init(controller: StylableNavigationController?, stylist: Stylist) {
        self.controller = controller
        self.stylist = stylist
        self.setNavigationButton(button: self.refreshNavigationButton)
    }

    enum Labels {
        static let refreshDashboardFinishedText = MKLocalizedString("dashboards.toast.refresh-finished",
                                                                    comment: "A toast message to tell the user the refresh has finished")
        static let refreshFailedText = MKLocalizedString("dashboards.toast.refresh-failed",
                                                         comment: "A toast to show with a refresh fail message")
        static let refreshStartedText = MKLocalizedString("dashboards.toast.refresh-started",
                                                         comment: "A toast to show when user starts refreshing")
    }
  
    private var refreshNavigationButton: UIBarButtonItem? {
        MKNavigationButton(edge: .leading,
                           icon: "icon-refresh") { [weak self] in
            self?.refreshDashboard()
        }.asUIBarButtonItem(stylist: self.stylist)
    }
    
    private var loadingButton: UIBarButtonItem? {
        MKNavigationButton.loading.asUIBarButtonItem(stylist: self.stylist)
    }
    
    private func refreshDashboard() {
        self.setNavigationButton(button: self.loadingButton)
        ToastView.show(text: Labels.refreshStartedText, style: .info)
        self.task = Task { @MainActor in
            do {
                defer {
                    self.setNavigationButton(button: self.refreshNavigationButton)
                }
                try await self.dashboardRefresher.startRefreshing()
                try await self.listenToStatus()
                try await self.dashboardRefresher.updateDashboard()
                ToastView.show(text: Labels.refreshDashboardFinishedText, style: .success)
            } catch {
                print(error)
                ToastView.show(text: Labels.refreshFailedText, style: .error)
            }
        }
    }

    private func listenToStatus() async throws {
        let refreshed = try await self.dashboardRefresher.getDashboardStatus()
        if refreshed { return }
        try await Task.sleep(for: .seconds(10))
        return try await self.listenToStatus()
    }

    private func setNavigationButton(button: UIBarButtonItem?) {
        DispatchQueue.main.async {
            self.controller?.navigationBar.topItem?.rightBarButtonItem = button
        }
    }
}

extension View {
    func asUIBarButtonItem(stylist: Stylist) -> UIBarButtonItem? {
        guard let view = UIHostingController(rootView: self.environmentObject(stylist)).view else { return nil }
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .clear
        let button = UIBarButtonItem(customView: view)
        return button
    }
}

extension MKNavigationButton where Label == LoadingView {
    static var loading: Self {
        MKNavigationButton(edge: .leading) {
            LoadingView()
        } action: {}
    }
}
