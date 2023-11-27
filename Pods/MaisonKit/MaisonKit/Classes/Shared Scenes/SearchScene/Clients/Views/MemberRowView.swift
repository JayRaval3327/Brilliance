// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct MemberRowView: View {

    private enum Constants {
        static let tagsHeight: CGFloat = 16
    }

    private let title: String
    private let tags: [TagFactory]
    private let subtitle: AnyView?

    @Environment(\.editMode) private var editMode

    private var isInEditMode: Bool {
        guard let isEditing = self.editMode?.wrappedValue.isEditing else { return false }
        return isEditing
    }

    init<Subtitle: View>(title: String, subtitle: Subtitle, tags: [TagFactory]) {
        self.title = title
        self.subtitle = subtitle.eraseToAnyView()
        self.tags = tags
    }

    var body: some View {
        self.buildRow()
    }

    @ViewBuilder private func buildRow() -> some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 5) {
                    Text(verbatim: self.title).style("title")
                        .frame(minHeight: Constants.tagsHeight)
                    self.buildTags()
                    Spacer()
                }.stackWithAccessory(if: !self.isInEditMode)
                if let subtitle = self.subtitle {
                    StylableGroup("info") {
                        subtitle
                    }
                }
            }
            .padding(.vertical, 13)
        }
        .frame(minHeight: 54) // so the view is not too low if there is no subtitle
        .contentShape(Rectangle()) // So the full row will be tappable
    }

    private func buildTags() -> some View {
        HStack(spacing: 5) {
            ForEach(self.tags) { tag in
                tag.makeView().eraseToAnyView()
            }
        }
    }
}

extension MemberRowView {
    init(client: MemberRowDisplayable) {
        self.title = client.title
        self.tags = client.tags
        self.subtitle = client.subtitles.isEmpty ? nil : LabeledValueView(values: client.subtitles).eraseToAnyView()
    }
}
