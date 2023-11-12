//  Copyright © 2023 LVMH. All rights reserved.

import UIKit
import Combine
import StylableSwiftUI
import SwiftUI

final class HomeViewController: TabBarRootViewController<HomeView> {

    private enum Labels {
        static let title = MKLocalizedString("home.navigationBar.title",
                                             comment: "The title of the home screen")
        static let searchPlaceholder = MKLocalizedString("home.navigation-bar.search.placeholder.title",
                                                         comment: "The title of the placeholder for searching clients globally")
    }

    var viewModel: HomeViewModel! {
        didSet {
            self.childView = HomeView(viewModel: self.viewModel)
        }
    }

    override var stylistSection: String? { return "homepage" }

    var searchController: MKSearchController? {
        didSet {
            self.searchController?.searchBarPlaceholder = Labels.searchPlaceholder
            self.navigationItem.searchController = self.searchController
        }
    }

    override var tabBarImageIcon: String { return "icon-home" }

    override var tabBarTitle: String {
        return MKLocalizedString(Labels.title,
                                 comment: "The tab icon title for Home")
    }

    private var cancellables = Set<AnyCancellable>()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Set the appearance for the refresh control in pull-to-refresh
        // TODO: We should be able to remove this when we drop iOS 15, by using the List's `scrollContentBackground(_:)`
        self.setSpinnerAppearance()
        self.stylist.$currentTheme
            .receive(on: DispatchQueue.main) // required to make sure the the `stylist` has the correct theme set.
            .sink { [weak self] _ in
                self?.setSpinnerAppearance()
        }.store(in: &self.cancellables)
        // END TODO
        self.title = Labels.title
        self.searchController?.stylistSection = self.stylistSection
        self.searchController?.isPresentedInModalContext = self.isModal
        self.searchController?.styleSearchBar()
        self.viewModel.fetchHomeItems()
        self.viewModel.$title
            .compactMap { $0 }
            .weakAssign(to: \.title, on: self)
            .store(in: &self.cancellables)
        self.setRightNavigationBarButtons()
        self.setLeftNavigationBarButtons()
    }
    private func setSpinnerAppearance() {
        let appearance = UIRefreshControl.appearance(whenContainedInInstancesOf: [ListAppearance.appearanceContainer, HomeViewController.self])
        appearance.tintColor = self.styleContainer.backgroundColor(for: "navbar/spinner/background")
    }

    private func setRightNavigationBarButtons() {
        self.viewModel.$availableNavigationRightBarActions
            .sink { [weak self] actions in
                self?.addItemsBarButtonIfNeeded(actions: actions, edge: .trailing, handleActionTypeAction: { action in
                    self?.viewModel.handleActionType(action: action)
                })
            }
            .store(in: &self.cancellables)

    }

    private func setLeftNavigationBarButtons() {
        self.viewModel.$availableNavigationLeftBarActions
            .sink { [weak self] actions in
                self?.addItemsBarButtonIfNeeded(actions: actions, edge: .leading, handleActionTypeAction: { action in
                    self?.viewModel.handleActionType(action: action)
                })
            }
            .store(in: &self.cancellables)
    }

    func addItemsBarButtonIfNeeded(actions: [NavigationBarAction],
                                   edge: MKNavigationButton<AnyView>.EdgeStyle,
                                   handleActionTypeAction: @escaping (ActionType) -> Void) {
        let items = actions.compactMap { action -> UIBarButtonItem? in
            switch action {
            case .single(let title, let action, let isEnabled, let badge):
                let button = NavigationButton(title: title,
                                              isEnabled: isEnabled,
                                              badgeTitle: badge,
                                              action: {
                    handleActionTypeAction(action)
                })
                return MKNavigationButton.buildMKNavigationButton(edge: edge,
                                                                  from: button,
                                                                  stylist: self.stylist,
                                                                  stylistPath: self.stylistPath)
                .asUIBarButtonItem()
            case .menu(let icon, let actions):
                return self.buildMenuItemsBarButton(actions: actions,
                                                    title: icon,
                                                    handleActionTypeAction: { menuAction in
                    handleActionTypeAction(menuAction.type)
                })
            }
        }
        switch edge {
        case .leading:
            self.setLeftBarButtonItems(items)
        case .trailing:
            self.setRightBarButtonItems(items)
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.prefersLargeTitles = true
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.navigationController?.navigationBar.prefersLargeTitles = false
    }
}
