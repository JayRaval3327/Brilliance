// 
//  AddProductViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//

import Foundation
import MaisonKit
import StylableSwiftUI

final class AddProductViewController: StylableViewController<AddProductView> {

    private enum Labels {
        static let title = MKLocalizedString("add-product.title", comment: "Title for the add producct page")
        static let searchBarPlaceholder = MKLocalizedString("add-product.search.placeholder",
                                                            comment: "The placeholder for searching in add product")
        static let saveTitle = MKLocalizedString("add-product.navigationBar.trailing.save.title", comment: "The title for the save button of the add product screen")
        static let cancelTitle = MKLocalizedString("add-product.navigationBar.leading.title", comment: "The title for the cancel button of the add product screen")
        static let nextTitle = MKLocalizedString("add-product.navigationBar.trailing.next.title", comment: "The title for the next button of the add product screen")
    }
    
    var searchController: MKSearchController? {
        didSet {
            self.searchController?.searchBarPlaceholder = Labels.searchBarPlaceholder
            self.searchController?.obscuresBackgroundDuringPresentation = false
            self.searchController?.searchResultsUpdater = self
            self.searchController?.isModalInPresentation = true
            self.searchController?.searchBar.delegate = self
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
        
        self.isModalInPresentation = true
        self.viewModel.logViewAnalytics()
    }
}

extension AddProductViewController: UISearchBarDelegate {
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        viewModel.getProduct(sku: viewModel.searchText)
    }
}

extension AddProductViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        self.viewModel.searchText = searchController.searchBar.text ?? ""
    }
}
