// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct FormTypeClientLabel: View {

    private let showSelectionOption: Bool
    private let title: String
    private let leadingViews: [any View]?
    private let info: [InfoData]
    private let trailingViews: [any View]?
    private let trailingIcon: ImageSource?
    private let variant: FormTypeState?
    private let onTap: () -> Void

    init(showSelectionOption: Bool = true,
         title: String,
         leadingViews: [any View]? = nil,
         info: [InfoData],
         trailingViews: [any View]? = nil,
         trailingIcon: ImageSource? = nil,
         variant: FormTypeState? = nil,
         onTap: @escaping () -> Void) {
        self.showSelectionOption = showSelectionOption
        self.title = title
        self.leadingViews = leadingViews
        self.info = info
        self.trailingViews = trailingViews
        self.trailingIcon = trailingIcon
        self.variant = variant
        self.onTap = onTap
    }

    var body: some View {
        Button(action: self.onTap) {
            HStack(alignment: .top, spacing: 5) {
                if showSelectionOption {
                    MaisonKitImage(source: .styledImage(identifier: "icon-select"))
                        .frame(width: 20, height: 20)
                }
                VStack(alignment: .leading, spacing: 4) {
                    self.buildTitleLine()
                    self.buildInfo()
                }
            }
            .style("background")
        }
    }

    private func buildTitleLine() -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 5) {
            Text.title(self.title)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: 5) {
                if let leadingViews {
                    ForEach(0..<leadingViews.count, id: \.self) { index in
                        leadingViews[index]
                            .eraseToAnyView()
                            .alignmentGuide(.firstTextBaseline) { $0.height / 1.1 }
                    }
                }
                Spacer()
                if let trailingViews {
                    ForEach(0..<trailingViews.count, id: \.self) { index in
                        trailingViews[index]
                            .eraseToAnyView()
                            .alignmentGuide(.firstTextBaseline) { $0.height / 1.1 }
                    }
                }
                if let trailingIcon {
                    MaisonKitImage(source: trailingIcon)
                        .frame(width: 20, height: 20)
                        .alignmentGuide(.firstTextBaseline) { $0.height / 1.1 }

                }
            }
        }
    }

    private func buildInfo() -> some View {
        VStack(alignment: .leading, spacing: 3) {
            ForEach(self.info) { data in
                switch data.style {
                case .icon(let icon):
                    Info(icon: icon,
                         value: data.value,
                         variant: data.variant,
                         alignment: .trailing)
                case .label(let label):
                    Info(label: label,
                         value: data.value,
                         variant: data.variant,
                         alignment: .trailing)
                case .none:
                    Info(infoValue: data.value, variant: data.variant)
                }
            }
        }
    }
}
