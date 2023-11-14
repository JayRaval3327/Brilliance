// 
//  JewelryBoxViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//

import UIKit
import MaisonKit

final class JewelryBoxViewController: StylableViewController<JewelryBoxView> {

    enum Labels {
        static let title = MKLocalizedString("jewelry-box.title",
                                             comment: "The title of the jewelry box screen")
    }
    
    var viewModel: JewelryBoxViewModel! {
        didSet {
            self.childView = JewelryBoxView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.title
        self.viewModel.fetchAllData()
        self.viewModel.logViewAnalytics()
    }
}
