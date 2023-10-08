//  Copyright © 2023 LVMH. All rights reserved.

struct VirtualConsultationLinkScene: Scene {

    private let linkID: String

    init(linkID: String) {
        self.linkID = linkID
    }

    func createViewController() -> VirtualConsultationLinkViewController {
        return VirtualConsultationLinkViewController()
    }

    func configure(controller: VirtualConsultationLinkViewController,
                   using factory: SceneFactory) {
        let viewModel = VirtualConsultationLinkViewModel(linkID: self.linkID)
        controller.viewModel = viewModel
    }
}
