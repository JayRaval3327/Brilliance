// 
//  NotesAndPreferencesViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import UIKit
import StylableSwiftUI
import MaisonKit

final class NotesAndPreferencesViewController: StylableViewController<NotesAndPreferencesView> {

    var viewModel: NotesAndPreferencesViewModel! {
        didSet {
            self.childView = NotesAndPreferencesView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
    }
}
