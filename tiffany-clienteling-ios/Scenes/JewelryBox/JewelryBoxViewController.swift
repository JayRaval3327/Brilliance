// 
//  JewelryBoxViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//

import UIKit
import MaisonKit

final class JewelryBoxViewController: StylableViewController<JewelryBoxView> {

    var viewModel: JewelryBoxViewModel! {
        didSet {
            self.childView = JewelryBoxView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Jewelery box"
    }
}
