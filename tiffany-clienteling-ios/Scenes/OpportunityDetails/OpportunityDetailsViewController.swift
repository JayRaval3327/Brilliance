// 
//  OpportunityDetailsViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//

import UIKit
import MaisonKit
import StylableSwiftUI

final class OpportunityDetailsViewController: StylableViewController<OpportunityDetailsView> {

    var viewModel: OpportunityDetailsViewModel! {
        didSet {
            self.childView = OpportunityDetailsView(viewModel: viewModel)
        }
    }
    
    private enum Labels {
        static let title = MKLocalizedString("opportunities.details.title", comment: "The navigation bar title for the opportunity details page")
    }
    
    private var task: Task<Void, Never>?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        let iconIdentifier = self.buildStylistIdentifier(identifier: "icon-edit")
        self.setRightBarButtonItems([
            NavigationButton(title: .image(.styledImage(identifier: iconIdentifier)),
                             action: { [weak self] in
                                 self?.viewModel.presentEditOpportunityForm()
                             })
        ])
        self.title = Labels.title
        viewModel.fetchForm()
        viewModel.fetchProducts()
        self.viewModel.logViewAnalytics()
    }
    
    private func buildStylistIdentifier(identifier: String) -> StylistIdentifier {
        let navBarIdentifier: String = StylistIdentifier.buildFullIdentifier(for: "navbar", variant: nil)
        let path = StylistIdentifier.Path(navBarIdentifier)
        return StylistIdentifier(identifier).within(path)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.viewModel.viewWillDisappear()
    }
}
