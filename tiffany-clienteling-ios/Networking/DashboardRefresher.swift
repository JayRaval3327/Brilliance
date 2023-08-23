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

    init(controller: StylableNavigationController?, stylist: Stylist) {
        self.controller = controller
        self.stylist = stylist
        self.setNavigationButton(button: self.refreshNavigationButton)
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
        self.dashboardRefresher.refreshDashboard { [weak self] in
            self?.setNavigationButton(button: self?.refreshNavigationButton)
        }   
    }
    
    private func setNavigationButton(button: UIBarButtonItem?) {
        self.controller?.navigationBar.topItem?.rightBarButtonItem = button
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
