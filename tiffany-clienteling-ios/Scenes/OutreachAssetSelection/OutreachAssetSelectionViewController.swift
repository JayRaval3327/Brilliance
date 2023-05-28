// 
//  OutreachAssetSelectionViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/05/2023.
//

import UIKit
import MaisonKit

final class OutreachAssetSelectionViewController: StylableViewController<OutreachAssetSelectionView> {
    
    private enum Labels {
        static let navigationBarTitle = MKLocalizedString("outreach.asset-selection.navigationBar.title",
                                                          comment: "Title for the screen where the user selects assets")
        static let navigationBarCancelButtonTitle = MKLocalizedString("outreach.asset-selection.navigationBar.leading.title",
                                                                    comment: "Title for the navigation bar button that cancel the asset selection")
        static let navigationBarNextButtonTitle = MKLocalizedString("outreach.asset-selection.navigationBar.trailing.title",
                                                                    comment: "Title for the navigation bar button that moves from template editing to as")
    }
    
    var viewModel: OutreachAssetSelectionViewModel! {
        didSet {
            self.childView = OutreachAssetSelectionView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.navigationBarTitle
        self.navigationItem.leftBarButtonItem?.title = Labels.navigationBarCancelButtonTitle
//        self.setLeftBarButtonItem(NavigationButton(title: .text(Labels.navigationBarCancelButtonTitle),
//                                                   action: { self.navigationController?.popViewController(animated: true) }))
        self.setRightBarButtonItem(NavigationButton(title: .text(Labels.navigationBarNextButtonTitle),
                                                    action: { [weak self] in self?.viewModel.didTapNext() }))
        self.viewModel.fetchAssets()
    }
                                                    
}
