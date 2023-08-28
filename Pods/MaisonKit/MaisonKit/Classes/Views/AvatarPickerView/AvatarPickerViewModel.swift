// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine
import Biodag
import StylableSwiftUI

final class AvatarPickerViewModel: ObservableObject {
    @Published var selectedAvatarId: String?
    @Published var selectedAvatar: SelectedAvatar?
    lazy var enableApplyButton: AnyPublisher<Bool, Never> = {
        $selectedAvatar
            .map({ $0 != nil })
            .eraseToAnyPublisher()
    }()

    let title: String
    let noteTitle: String
    let noteSubtitle: String
    let avatarData: [SelectedAvatar]
    let stylistSection: StylistIdentifier?
    private let onApply: (SelectedAvatar?) -> Void
    let onDismiss: (() -> Void)?

    private var avatarPickerCancellable: AnyCancellable?

    init(title: String,
         noteTitle: String,
         noteSubtitle: String,
         data: [SelectedAvatar],
         selectedAvatar: SelectedAvatar?,
         stylistSection: StylistIdentifier?,
         onDismiss: (() -> Void)? = nil,
         onApply: @escaping (SelectedAvatar?) -> Void) {
        self.title = title
        self.noteTitle = noteTitle
        self.noteSubtitle = noteSubtitle
        self.avatarData = data
        self.selectedAvatar = selectedAvatar
        self.stylistSection = stylistSection
        self.onApply = onApply
        self.onDismiss = onDismiss
    }

    func didTapApply() {
        self.onApply(self.selectedAvatar)
    }

    // Returns whether an item is selected
    func isAvatarSelected(_ avatar: SelectedAvatar) -> Bool {
        self.selectedAvatar?.id == avatar.id
    }

    func selectAvatar(_ avatar: SelectedAvatar?) {
        self.selectedAvatar = avatar
    }
}
