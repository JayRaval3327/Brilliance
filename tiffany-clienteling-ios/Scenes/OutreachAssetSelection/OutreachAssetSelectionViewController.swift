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
        static let navigationBarTitle = MKLocalizedString("outreach.template-selection.navigationBar.title",
                                                          comment: "Title for the screen where the user selects templates")
        static let navigationBarCancelButtonTitle = MKLocalizedString("outreach.template-selection.navigationBar.leading.title",
                                                                    comment: "Title for the navigation bar button that cancel the template selection")
        static let navigationBarNextButtonTitle = MKLocalizedString("outreach.template-selection.navigationBar.trailing.title",
                                                                    comment: "Title for the navigation bar button that moves from template selection to template editing")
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
        self.setRightBarButtonItem(NavigationButton(title: .text(Labels.navigationBarNextButtonTitle),
                                                    action: { [weak self] in self?.viewModel.didTapNext() }))
        self.viewModel.fetchAssets()
    }
                                                    
}
