//  Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI

struct AvatarPickerScene: Scene {

    let title: String
    let noteTitle: String
    let noteSubtitle: String
    let stylistSection: StylistIdentifier?
    let data: [SelectedAvatar]
    let selectedAvatar: SelectedAvatar?
    let onDismiss: (AvatarPickerViewController) -> Void
    let onApply: (AvatarPickerViewController, SelectedAvatar?) -> Void

    init(title: String,
         noteTitle: String,
         noteSubtitle: String,
         stylistSection: StylistIdentifier?,
         data: [SelectedAvatar],
         selectedAvatar: SelectedAvatar?,
         onDismiss: @escaping (AvatarPickerViewController) -> Void,
         onApply: @escaping (AvatarPickerViewController, SelectedAvatar?) -> Void) {
        self.title = title
        self.noteTitle = noteTitle
        self.noteSubtitle = noteSubtitle
        self.stylistSection = stylistSection
        self.data = data
        self.selectedAvatar = selectedAvatar
        self.onDismiss = onDismiss
        self.onApply = onApply
    }

    func createViewController() -> AvatarPickerViewController {
        return AvatarPickerViewController()
    }

    func configure(controller: AvatarPickerViewController,
                   using factory: SceneFactory) {
        let viewModel = AvatarPickerViewModel(title: self.title,
                                              noteTitle: self.noteTitle,
                                              noteSubtitle: self.noteSubtitle,
                                              data: self.data,
                                              selectedAvatar: self.selectedAvatar,
                                              stylistSection: self.stylistSection,
                                              onDismiss: { [weak controller, onDismiss] in
                                                 guard let controller = controller else { return }
                                                 onDismiss(controller)
                                              },
                                              onApply: { [weak controller, onApply] selectedAvatar in
                                                 guard let controller = controller else { return }
                                                 onApply(controller, selectedAvatar)
                                              })
        controller.viewModel = viewModel
    }
}
