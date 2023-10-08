//  Copyright © 2023 LVMH. All rights reserved.

struct VirtualConsultationScene: Scene {
    // A closure to be invoked to leave the consultation.
    public let onLeave: (UIViewController) -> Void
    // A closure to be invoked to dismiss the screen after ending of the consultation.
    private let onFinish: ((UIViewController) -> Void)?

    init(onLeave: @escaping (UIViewController) -> Void,
         onFinish: ((UIViewController) -> Void)?) {
        self.onLeave = onLeave
        self.onFinish = onFinish
    }

    func createViewController() -> VirtualConsultationViewController {
        return VirtualConsultationViewController()
    }

    func configure(controller: VirtualConsultationViewController,
                   using factory: SceneFactory) {
        let router = DefaultVirtualConsultationRouter(controller: controller, factory: factory)
        let viewModel = VirtualConsultationViewModel(router: router) {
            self.onLeave(controller)
        } onFinish: {
            controller.dismiss(animated: true)
        }

        controller.onLeave = { [weak controller] in
            if let controller {
                onLeave(controller)
            }
        }
        controller.viewModel = viewModel
    }
}
