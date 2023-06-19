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
    }
    
    var searchController: MKSearchController? {
        didSet {
            self.searchController?.searchBarPlaceholder = Labels.searchBarPlaceholder
            self.searchController?.delegate = searchController?.searchResultsController as? UISearchControllerDelegate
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
    }
}

extension AddProductViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        
    }
    
}
