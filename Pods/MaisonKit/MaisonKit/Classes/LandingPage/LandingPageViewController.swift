//  Copyright © 2024 LVMH. All rights reserved.

import UIKit
import Combine
import StylableSwiftUI
import SwiftUI

/// A view controller representing the landing page in the application and serving as the root for a tab bar.
final public class LandingPageViewController: TabBarRootViewController<LandingPageView> {
    private enum Labels {
        static let title = MKLocalizedString("home.navigationBar.title",
                                             comment: "The title of the home screen")
        static let searchPlaceholder = MKLocalizedString("home.navigation-bar.search.placeholder.title",
                                                         comment: "The title of the placeholder for searching clients globally")
    }

    /// The stylist section associated with the landing page.
    var styleName: String?
    /// The title for the landing page in the app's tab bar.
    var tabTitle: String?
    /// The image icon for the landing page in the app's tab bar.
    var tabIcon: String?

    /// Initializes a new instance of LandingPageViewController.
    /// - Parameters:
    ///   - styleName: The stylist section associated with the landing page.
    ///   - tabTitle: The title for the landing page in the app's tab bar.
    ///   - tabIcon: The image icon for the landing page in the app's tab bar.
    init(styleName: String? = nil,
         tabTitle: String? = nil,
         tabIcon: String? = nil) {
        self.styleName = styleName
        self.tabTitle = tabTitle
        self.tabIcon = tabIcon
        super.init(nibName: nil, bundle: nil)
    }

    /// Required initializer when creating the view controller from a storyboard.
    /// - Parameter coder: An NSCoder object used for decoding the instance.
    required public init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    /// The view model associated with the landing page view controller.
    var viewModel: LandingPageViewModel! {
        didSet {
            self.childView = LandingPageView(viewModel: viewModel)
        }
    }

    /// The stylist section associated with the landing page.
    public override var stylistSection: String? {
        return self.styleName
    }

    var searchController: MKSearchController? {
        didSet {
            self.searchController?.searchBarPlaceholder = Labels.searchPlaceholder
            self.navigationItem.searchController = self.searchController
        }
    }

    override var tabBarImageIcon: String {
        return self.tabIcon ?? ""
    }

    override var tabBarTitle: String {
        return self.tabTitle ?? ""
    }

    private var cancellables = Set<AnyCancellable>()

    public override func viewDidLoad() {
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
        self.viewModel.fetchItems()
        self.viewModel.fetchNavigationActions()
        self.viewModel.$title
            .compactMap { $0 }
            .weakAssign(to: \.title, on: self)
            .store(in: &self.cancellables)
        self.setRightNavigationBarButtons()
        self.setLeftNavigationBarButtons()
    }

    private func setSpinnerAppearance() {
        let appearance = UIRefreshControl.appearance(whenContainedInInstancesOf: [ListAppearance.appearanceContainer, LandingPageViewController.self])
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

    public override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.prefersLargeTitles = true
    }

    public override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.navigationController?.navigationBar.prefersLargeTitles = false
    }
}
