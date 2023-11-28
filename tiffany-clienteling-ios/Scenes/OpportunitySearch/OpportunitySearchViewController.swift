// 
//  OpportunitySearchViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import UIKit
import StylableSwiftUI
import MaisonKit

final class OpportunitySearchViewController: StylableViewController<OpportunitySearchView> {

    var viewModel: OpportunitySearchViewModel! {
        didSet {
            self.childView = OpportunitySearchView(viewModel: viewModel)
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
