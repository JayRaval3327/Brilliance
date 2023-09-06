//
//  MemberRowView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 17/08/2023.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI
struct LabeledValueView: View {

    let values: [LabeledValue]

    init(values: [LabeledValue]) {
        self.values = values
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            ForEach(Array(zip(self.values.indices, self.values)), id: \.0) { (_, item) in
                HStack(alignment: .top) {
                    Text(verbatim: item.label)
                        .style("subtitle")
                    Text(verbatim: item.value)
                        .style("title")
                }
            }
        }
    }
}

struct MemberRowView: View {
    private let title: String
    private let tags: [TagFactory]
    private let subtitle: AnyView?
    private let indicatorVariant: String?
    private let showIndicator: Bool
    @Environment(\.editMode) private var editMode

    enum Constants {
        static let indicatorSize: CGFloat = 7
    }
    
    private var isInEditMode: Bool {
        guard let isEditing = self.editMode?.wrappedValue.isEditing else { return false }
        return isEditing
    }

    init<Subtitle: View>(title: String,
                         subtitle: Subtitle,
                         tags: [TagFactory],
                         showIndicator: Bool,
                         indicatorVariant: String? = nil) {
        self.title = title
        self.subtitle = subtitle.eraseToAnyView()
        self.tags = tags
        self.showIndicator = showIndicator
        self.indicatorVariant = indicatorVariant
    }

    var body: some View {
        self.buildRow()
    }

    @ViewBuilder private func buildRow() -> some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 5) {
                    self.buildIndicator()
                    Text(verbatim: self.title).style("title")
                        .frame(minHeight: 16)
                    Spacer()
                }.stackWithAccessory(if: !self.isInEditMode)
                if let subtitle = self.subtitle {
                    StylableGroup("info") {
                        subtitle
                    }
                }
                HStack(spacing: 5) {
                    self.buildTags()
                }

            }
            .padding(.vertical, 13)
        }
        .frame(minHeight: 54) // so the view is not too low if there is no subtitle
        .accessibility(identifier: "client-row")
        .contentShape(Rectangle()) // So the full row will be tappable
    }
    
    @ViewBuilder
    private func buildIndicator() -> some View {
        if self.showIndicator {
            StylableGroup(StylistIdentifier.buildFullIdentifier(
                for: "contactable",
                variant: self.indicatorVariant)) {
                    Rectangle()
                        .fill(.clear)
                        .frame(width: Constants.indicatorSize, height: Constants.indicatorSize)
                        .style("background")
                }
        }
    }

    private func buildTags() -> some View {
        HStack(spacing: 5) {
            ForEach(self.tags) { tag in
                tag.makeView()
                    .eraseToAnyView()
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
            }
        }
    }
}

enum ViewStackIdentifierConstants {
    static let defaultDisclosureIndicator: StylistIdentifier = "icon-right"
}

extension View {

    @ViewBuilder
    func stackWithAccessory(accessoryIdentifier: StylistIdentifier = ViewStackIdentifierConstants.defaultDisclosureIndicator,
                            if condition: Bool) -> some View {
        HStack {
            self
            if condition {
                Spacer()
                MaisonKitImage(source: .styledImage(identifier: accessoryIdentifier))
                    .frame(width: 20, height: 20)
            }
        }
    }

    @ViewBuilder
    func stackWithAccessory(accessoryIdentifier: StylistIdentifier = ViewStackIdentifierConstants.defaultDisclosureIndicator,
                            editMode: EditMode = .inactive) -> some View {
        // We don't show the accessory indicator if we're in edit mode
        self.stackWithAccessory(accessoryIdentifier: accessoryIdentifier, if: editMode == .inactive)
    }
}

extension MemberRowView {
    init(client: MemberRowDisplayable) {
        self.title = client.title
        self.tags = client.tags
        self.subtitle = client.subtitles.isEmpty ? nil : LabeledValueView(values: client.subtitles).eraseToAnyView()
        self.showIndicator = client.isContactable != nil
        self.indicatorVariant = client.isContactable == true ? nil : "disabled"
    }
}

struct MemberRowView_Preview: PreviewProvider {
    static var previews: some View {
        MemberRowView(client: MemberRowDisplayable(id: "",
                                                   title: "Sarah Materazzo",
                                                   subtitles: [
                                                    LabeledValue(label: "Last Contacted", value: "September 26, 2023"),
                                                    LabeledValue(label: "Last Purchase Date", value: "December 25, 2022")
                                                   ],
                                                   tags: [
                                                    TagFactory(title: "Unassigned"),
                                                    TagFactory(title: "Not Mine"),
                                                    TagFactory.mine
                                                   ],
                                                   isContactable: true))
        .padding()
            .environmentObject(Stylist.create())
    }
}
