// 
//  OpportunitySearchViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import UIKit
import StylableSwiftUI
import MaisonKit

final class OpportunitySearchViewController: StylableViewController<OpportunitySearchViewWrapper> {

    var viewModel: OpportunitySearchViewModel! {
        didSet {
            self.childView = OpportunitySearchViewWrapper(viewModel: self.viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.viewModel.listenToSearchText()
    }
}

extension OpportunitySearchViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        self.viewModel.searchText = searchController.searchBar.text ?? ""
    }
}
