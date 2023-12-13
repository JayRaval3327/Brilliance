//  Copyright © 2023 LVMH. All rights reserved.

struct VirtualConsultationLinkScene: Scene {

    private let connectID: String

    init(connectID: String) {
        self.connectID = connectID
    }

    func createViewController() -> VirtualConsultationLinkViewController {
        return VirtualConsultationLinkViewController()
    }

    func configure(controller: VirtualConsultationLinkViewController,
                   using factory: SceneFactory) {
        let viewModel = VirtualConsultationLinkViewModel(connectID: self.connectID)
        controller.viewModel = viewModel
    }
}
