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

    private enum Lables {
        static let title = MKLocalizedString("Notes And Preferences", comment: "")
    }
    
    var viewModel: NotesAndPreferencesViewModel! {
        didSet {
            self.childView = NotesAndPreferencesView(viewModel: viewModel)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Lables.title
        Task { [weak viewModel] in
            await viewModel?.fetchItems()
        }
    }
}
