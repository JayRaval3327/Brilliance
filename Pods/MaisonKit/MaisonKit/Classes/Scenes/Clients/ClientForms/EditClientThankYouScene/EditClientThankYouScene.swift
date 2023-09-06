//  Copyright © 2023 LVMH. All rights reserved.

struct EditClientThankYouScene: Scene {

    private let clientID: String
    private let welcomeTitle: String
    private let welcomeSubtitle: String
    private let instructionTitle: String
    private let onDismiss: () -> Void

    init(clientID: String,
         welcomeTitle: String,
         welcomeSubtitle: String,
         instructionTitle: String,
         onDismiss: @escaping () -> Void) {
        self.clientID = clientID
        self.welcomeTitle = welcomeTitle
        self.welcomeSubtitle = welcomeSubtitle
        self.instructionTitle = instructionTitle
        self.onDismiss = onDismiss
    }

    func createViewController() -> EditClientThankYouViewController {
        return EditClientThankYouViewController()
    }

    func configure(controller: EditClientThankYouViewController,
                   using factory: SceneFactory) {
        let viewModel = EditClientThankYouViewModel(clientID: self.clientID,
                                                    welcomeTitle: self.welcomeTitle,
                                                    welcomeSubtitle: self.welcomeSubtitle,
                                                    instructionTitle: self.instructionTitle,
                                                    onDismiss: self.onDismiss)
        controller.viewModel = viewModel
    }
}
