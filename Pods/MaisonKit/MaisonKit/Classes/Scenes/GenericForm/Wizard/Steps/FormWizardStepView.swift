// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import Combine
import StylableSwiftUI
import MaisonKitUI

/// The view to show wizard form pages and data
public struct FormWizardStepView<Object>: View {

    @ObservedObject private var viewModel: FormWizardStepViewModel<Object>

    /// Creates a new GenericFormView
    /// - Parameters:
    ///   - viewModel: The generic form view model to handle the view data
    public init(viewModel: FormWizardStepViewModel<Object>) {
        self.viewModel = viewModel
    }

    public var body: some View {
        GenericForm.FormView<Object>(viewModel: self.viewModel)
    }
}
