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
        static let title = MKLocalizedStringEnglishFallBack("opportunities.title",
                                                            comment: "The title of the opportunities navigation title")
        static let searchBarPlaceholder = MKLocalizedStringEnglishFallBack("opportunities.search.navigationBar.search.placeholder",
                                                                           comment: "Placeholder for the search bar while searching for clients")
    }
    
    var viewModel: OpportunitiesViewModel! {
        didSet {
            self.childView = OpportunitiesView(viewModel: viewModel)
        }
    }
    
    override var stylistSection: String? {
        return "opportunities"
    }
    
    var searchController: MKSearchController? {
        didSet {
            self.searchController?.searchBarPlaceholder = Labels.searchBarPlaceholder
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
        self.viewModel.getOpportunities()
        self.viewModel.logViewAnalytics()
        self.styleSearchController()
    }

    private func styleSearchController() {
        self.searchController?.navBarVariant = nil
        self.searchController?.isPresentedInModalContext = self.isModal
        self.searchController?.styleSearchBar()
    }
//    
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        self.navigationController?.navigationBar.prefersLargeTitles = true
//    }
//
//    override func viewWillDisappear(_ animated: Bool) {
//        super.viewWillDisappear(animated)
//        self.navigationController?.navigationBar.prefersLargeTitles = false
//    }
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
