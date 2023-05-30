// 
//  NotesAndPreferencesTabFormViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import UIKit
import StylableSwiftUI
import MaisonKit

final class NotesAndPreferencesTabFormViewController: StylableViewController<NotesAndPreferencesTabFormView> {

    var viewModel: NotesAndPreferencesTabFormViewModel! {
        didSet {
            self.childView = NotesAndPreferencesTabFormView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
    }
}
