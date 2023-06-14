// 
//  AddProductViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//

import Foundation
import MaisonKit

final class AddProductViewController: StylableViewController<AddProductView> {

    var viewModel: AddProductViewModel! {
        didSet {
            self.childView = AddProductView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
    }
}
