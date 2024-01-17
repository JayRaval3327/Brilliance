// Copyright © 2021 LVMH. All rights reserved.

import UIKit
import Combine
import StylableSwiftUI

// swiftlint:disable:next type_name
final class Client360NotesAndPreferencesViewController: StylableViewController<GenericForm.FormView<AnyFormData>> {

    enum Labels {
        static let defaultNavigationBarTitle =  MKLocalizedString("client360.notes-and-preferences.navigationBar.title",
                                                                  comment: "Title for the client 360 notes and preferences subview navigation bar")
    }

    var viewModel: Client360NotesAndPreferencesViewModel! {
        didSet {
            self.childView = GenericForm.FormView(viewModel: self.viewModel)
        }
    }

    override var stylistSection: String? {
        return "clients/profile"
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = Labels.defaultNavigationBarTitle
        self.viewModel.fetchNotesAndPreferences()
        self.viewModel.logViewAnalytics()
    }
}
