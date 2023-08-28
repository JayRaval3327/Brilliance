// Copyright © 2023 LVMH. All rights reserved.
import Foundation
import StylableSwiftUI

public struct AvatarPickerRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "AvatarPickerRouteDescriptor"

    public let title: String
    public let noteTitle: String
    public let noteSubtitle: String
    public let stylistSection: StylistIdentifier?
    public let data: [SelectedAvatar]
    public let selectedAvatar: SelectedAvatar?
    public let onDismiss: (UIViewController) -> Void
    public let onApply: (UIViewController, SelectedAvatar?) -> Void

    public init(title: String,
                noteTitle: String,
                noteSubtitle: String,
                stylistSection: StylistIdentifier?,
                data: [SelectedAvatar],
                selectedAvatar: SelectedAvatar?,
                onDismiss: @escaping (UIViewController) -> Void,
                onApply: @escaping (UIViewController, SelectedAvatar?) -> Void) {
        self.title = title
        self.noteTitle = noteTitle
        self.noteSubtitle = noteSubtitle
        self.stylistSection = stylistSection
        self.data = data
        self.selectedAvatar = selectedAvatar
        self.onDismiss = onDismiss
        self.onApply = onApply
    }
}
