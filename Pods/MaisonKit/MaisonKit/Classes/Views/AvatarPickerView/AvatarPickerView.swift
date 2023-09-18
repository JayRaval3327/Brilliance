// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI
import StylableSwiftUI

struct AvatarPickerView: View {

    @ObservedObject private var viewModel: AvatarPickerViewModel

    private enum Constants {
        static let numberOfColumns = 4
    }

    init(viewModel: AvatarPickerViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        MKList {
            VStack(alignment: .leading, spacing: 16) {
                Note(title: self.viewModel.noteTitle,
                     subtitle: self.viewModel.noteSubtitle)
                FormGroup {
                    FormField(showDivider: false) {
                        FormTypeGroupGrid(numberOfColumns: Constants.numberOfColumns,
                                          edgeInsets: EdgeInsets(vertical: 6, horizontal: 6),
                                          itemAlignment: .top) {
                            ForEach(self.viewModel.avatarData.indices, id: \.self) { index in
                                self.createFormImage(from: self.viewModel.avatarData[index], accessibilityIdentifier: "avatar_\(index)")
                            }
                        }
                    }
                    .style("background")
                }
                Spacer()
            }
            .accessibilityIdentifier("avatars_container")
            .padding()
        }
    }

    @ViewBuilder
    private func createFormImage(from avatar: SelectedAvatar, accessibilityIdentifier: String) -> some View {

        Group {
            if let imageURL = avatar.imageURL {
                FormTypeImage(image: ImageSource.url(imageURL),
                              aspectRatio: .fill,
                              subtitle: avatar.name,
                              isSelected: self.viewModel.isAvatarSelected(avatar),
                              onTap: {
                    self.viewModel.selectAvatar(avatar)
                })
                .accessibilityIdentifier(accessibilityIdentifier)
            } else {
                FormTypeImage(title: avatar.name.initials(),
                              subtitle: avatar.name,
                              isSelected: self.viewModel.isAvatarSelected(avatar),
                              onTap: {
                    self.viewModel.selectAvatar(avatar)
                })
                .accessibilityIdentifier(accessibilityIdentifier)
            }
        }
        .padding(.top, self.indexOfAvatar(avatar) < Constants.numberOfColumns ? 0 : 14)
    }

    private func indexOfAvatar(_ avatar: SelectedAvatar) -> Int {
        return self.viewModel.avatarData.firstIndex(of: avatar) ?? 0
    }
}
