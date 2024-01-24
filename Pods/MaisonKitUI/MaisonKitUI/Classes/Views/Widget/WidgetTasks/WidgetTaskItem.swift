// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

public struct WidgetTaskItem: View {

    private let leadingIcon: ImageSource
    private let title: String
    private let dateInfo: InfoData
    private let clientInfo: InfoData

    /// Creates ne `WidgetTaskItem`
    /// - Parameters:
    ///   - leadingIcon: The icon will describe the task.
    ///   - title: The title of the task.
    ///   - dateInfo: The date of the task it can be today, tomorrow, upcoming or overdue.
    ///   - clientInfo: The client info will be displayed on the right of the date.
    public init(leadingIcon: ImageSource, title: String, dateInfo: InfoData, clientInfo: InfoData) {
        self.leadingIcon = leadingIcon
        self.title = title
        self.dateInfo = dateInfo
        self.clientInfo = clientInfo
    }

    public var body: some View {
        StylableGroup("item") {
            VStack(spacing: 0) {
                HStack(spacing: 8) {
                    MaisonKitImage(source: self.leadingIcon)
                        .frame(width: 20, height: 20)
                    VStack(alignment: .leading, spacing: 3) {
                        self.buildTitle()
                        self.buildInfos()
                    }
                    self.buildTrailingView()
                }
                .padding(.vertical, 10)
                Divider()
            }
            .style("background")
        }
    }

    @ViewBuilder
    private func buildTitle() -> some View {
        Text.title(self.title)
            .lineLimit(nil)
            .fixedSize(horizontal: false, vertical: true)
    }

    @ViewBuilder
    private func buildInfos() -> some View {
        HStack(spacing: 6) {
            self.buildInfoItem(info: self.dateInfo)
            self.buildInfoItem(info: self.clientInfo)
        }
    }

    @ViewBuilder
    func buildInfoItem(info: InfoData) -> some View {
        switch info.style {
        case .icon(let icon):
            Info(icon: icon,
                 value: info.value,
                 variant: info.variant)
        case .label(let label):
            Info(label: label,
                 value: info.value,
                 variant: info.variant,
                 alignment: .trailing)
        case .none:
            Info(infoValue: info.value, variant: info.variant)
        }
    }

    @ViewBuilder
    private func buildTrailingView() -> some View {
        Spacer()
        MaisonKitImage(source: .styledImage(identifier: "icon-right"))
            .frame(width: 20, height: 20)
    }
}
#if DEBUG
struct WidgetTaskItem_Previews: PreviewProvider {
    static var previews: some View {
        WidgetTaskItem(leadingIcon: .styledImage(identifier: "icon-task"),
                       title: "Item",
                       dateInfo: .init(value: "(Overdue)", variant: .warning),
                       clientInfo: .init(label: "label", value: "Value"))
        .environmentObject(Stylist.create())
    }
}
#endif
