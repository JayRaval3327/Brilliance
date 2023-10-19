//  Copyright © 2023 LVMH. All rights reserved.

struct VirtualConsultationScene: Scene {
    private let connectID: String
    // A closure to be invoked to leave the consultation.
    private let onLeave: (UIViewController) -> Void

    /// Create new `VirtualConsultationScene`
    /// - Parameters:
    ///   - connectID: The id of the virtual consultation.
    ///   - onLeave: A closure to invoke when the leave button is pressed.
    init(connectID: String,
         onLeave: @escaping (UIViewController) -> Void) {
        self.connectID = connectID
        self.onLeave = onLeave
    }

    func createViewController() -> VirtualConsultationViewController {
        return VirtualConsultationViewController()
    }

    func configure(controller: VirtualConsultationViewController,
                   using factory: SceneFactory) {
        let router = DefaultVirtualConsultationRouter(controller: controller, factory: factory)
        let viewModel = VirtualConsultationViewModel(router: router, connectID: self.connectID)

        controller.onLeave = { [weak controller] in
            if let controller {
                onLeave(controller)
            }
        }
        controller.viewModel = viewModel
    }
}
