// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view that represents a client in a list
public struct ClientRow: View {

    private let title: String
    private let tags: [any View]
    private let trailingIcon: ImageSource?
    private let infoItems: [InfoData]
    private let showDivider: Bool

    /// Creates a new `ClientRow`.
    /// - Parameters:
    ///   - title: The title to display prominently on the row. Usually this is the client's name.
    ///   - tags: An array of utility views to display after the customer name in a horizontal array. Usually you will use `Tag` views for this.
    ///   - trailingIcon: An icon to display on the trailing edge of the view. Usually a disclosure indicator.
    ///   - infoItems: A set of items to display below the title. Usually you will show KPIs related to the client on this.
    ///   For example the date at which they last made a purchase.
    public init(title: String,
                tags: [any View],
                trailingIcon: ImageSource,
                infoItems: [InfoData],
                showDivider: Bool) {
        self.title = title
        self.tags = tags
        self.trailingIcon = trailingIcon
        self.infoItems = infoItems
        self.showDivider = showDivider
    }

    public var body: some View {
        StylableGroup("client-row") {
            VStack(spacing: 0) {
                HStack(alignment: .top, spacing: 5) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 5) {
                            Text.title(self.title)
                            ForEach(0..<self.tags.count, id: \.self) { index in
                                self.tags[index]
                                    .eraseToAnyView()
                            }
                            Spacer()
                            if let trailingIcon {
                                MaisonKitImage(source: trailingIcon)
                                    .frame(width: 20, height: 20)
                            }
                        }
                        ForEach(self.infoItems) { data in
                            switch data.style {
                            case .icon(let icon):
                                Info(icon: icon,
                                     value: data.value,
                                     variant: data.variant)
                            case .label(let label):
                                Info(label: label,
                                     value: data.value,
                                     variant: data.variant)
                            case .none:
                                Info(infoValue: data.value, variant: data.variant)
                            }
                        }
                    }
                }.padding(.vertical, 12)

                if self.showDivider {
                    Divider()
                }
            }
            .style("background")
            .frame(maxWidth: .infinity, alignment: .leading)
            .clipped()
        }
    }
}

#if DEBUG
struct ClientRow_Previews: PreviewProvider {

    static var previews: some View {
        ScrollView {
            ClientRow(title: "Customer name",
                      tags: [Tag.mine, Tag(title: "Test").tagStyle(.secondary)],
                      trailingIcon: .system(name: "star"),
                      infoItems: [
                        InfoData(icon: .system(name: "star"), value: "Month day, year"),
                        InfoData(icon: .system(name: "star"), value: "Month day, year")
                      ],
                      showDivider: true)
        }
        .padding()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
