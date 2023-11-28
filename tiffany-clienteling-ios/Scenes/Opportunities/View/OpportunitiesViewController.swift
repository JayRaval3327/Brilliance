// 
//  OpportunitiesViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import UIKit
import MaisonKit
import StylableSwiftUI

final class OpportunitiesViewController: StylableViewController<OpportunitiesView> {

    private enum Labels {
        static let title = MKLocalizedString("opportunities.title",
                                             comment: "The title of the opportunities navigation title")
        static let searchBarPlaceholder = MKLocalizedStringEnglishFallBack("Search Opportunities", comment: "")
    }
    
    var viewModel: OpportunitiesViewModel! {
        didSet {
            self.childView = OpportunitiesView(viewModel: viewModel)
        }
    }
    
    override var stylistSection: String? {
        "opportunities"
    }
    
    var searchController: MKSearchController? {
        didSet {
            self.searchController?.searchBarPlaceholder = Labels.searchBarPlaceholder
//            self.overrideSearchResultsControllerBackground()
            self.navigationItem.searchController = self.searchController
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.tabBarItem.title = Labels.title
        self.setRightBarButtonItem(NavigationButton(title: .image(.disk(name: "icon-add")), action: { [weak self] in
            self?.viewModel.presentNewOpportunityForm()
        }))
        viewModel.getOpportunities()
        self.viewModel.logViewAnalytics()
        self.styleSearchController()
    }

    private func overrideSearchResultsControllerBackground() {
        // We don't want this controller to override the navigation color of the backgrond image, so we disable its
        // background color. We want the color to be transparent in this case so we can see the background image in featured lists.
        self.searchController?.searchResultsController?.view.backgroundColor = .clear
    }
    
    private func styleSearchController() {
        self.searchController?.navBarVariant = nil
//        self.searchController?.stylistSection = self.stylistSection
        self.searchController?.isPresentedInModalContext = self.isModal
        self.searchController?.styleSearchBar()
    }
}

extension UIViewController {
    var isModal: Bool {
        let presentingIsModal = self.presentingViewController != nil
        let presentingIsNavigation = self.navigationController?.presentingViewController?.presentedViewController == self.navigationController
            && self.navigationController != nil
        let presentingIsTabBar = self.tabBarController?.presentingViewController is UITabBarController
        let isFullScreen = (self.navigationController?.modalPresentationStyle == .fullScreen ||
                            self.modalPresentationStyle == .fullScreen ||
                            self.tabBarController?.presentationController?.presentationStyle == .fullScreen)

        return (presentingIsModal || presentingIsNavigation || presentingIsTabBar) && !isFullScreen
    }
}
