// 
//  AddProductViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//

import Foundation
import MaisonKit
import UIKit
import Combine
import Biodag
import StylableSwiftUI

final class AddProductViewController: StylableViewController<AddProductView> {

    private enum Labels {
        static let title = MKLocalizedString("add-product.title", comment: "")
        static let searchBarPlaceholder = MKLocalizedString("add-product.search.placeholder",
                                                            comment: "The placeholder for searching in add product")
        static let saveTitle = MKLocalizedString("add-product.navigationBar.trailing.save.title", comment: "")
        static let cancelTitle = MKLocalizedString("add-product.navigationBar.leading.title", comment: "")
    }
    
    var searchController: MKSearchController? {
        didSet {
            self.searchController?.searchBarPlaceholder = Labels.searchBarPlaceholder
            self.searchController?.obscuresBackgroundDuringPresentation = false
            self.searchController?.searchResultsUpdater = self
            self.searchController?.delegate = self
            self.navigationItem.searchController = self.searchController
        }
    }
    
    var viewModel: AddProductViewModel! {
        didSet {
            self.childView = AddProductView(viewModel: viewModel)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        
        self.searchController?.isPresentedInModalContext = true
        self.searchController?.styleSearchBar()
        
        self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.cancelTitle), action: { [weak self] in
            self?.viewModel.didTapClose()
        }))
        
        self.setRightBarButtonItem(NavigationButton(title: .text(Labels.saveTitle), action: { [weak self] in
            self?.viewModel.didTapSave()
        }))
    }
}

extension AddProductViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        print(searchController.searchBar.text ?? "")
        self.viewModel.searchText = searchController.searchBar.text ?? ""
    }
    
}

extension AddProductViewController: UISearchControllerDelegate {
    func willDismissSearchController(_ searchController: UISearchController) {
    }

    func didPresentSearchController(_ searchController: UISearchController) {
        self.viewModel.startListeningToSearchTextUpdates()
    }

    func willPresentSearchController(_ searchController: UISearchController) {
    }
}
