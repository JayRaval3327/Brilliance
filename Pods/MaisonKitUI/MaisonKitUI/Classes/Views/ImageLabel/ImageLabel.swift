// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view that displays Image with a label and value below.
public struct ImageLabel: View {

    private let image: ImageSource
    private let label: String?
    private let value: String

    /// Creates a new `ImageLabel` view
    /// - Parameters:
    ///   - image: The image to display
    ///   - label: The optional lable for this ImageLabel
    ///   - value: The value for this ImageLabel
    public init(image: ImageSource, label: String? = nil, value: String) {
        self.image = image
        self.label = label
        self.value = value
    }

    public var body: some View {
        StylableGroup("image-label") {
            VStack(spacing: 8) {
                MaisonKitImage(source: image)
                    .frame(width: 60, height: 60)
                    .aspectRatio(contentMode: .fit)
                    .style("background")
                    .padding(.horizontal, 9)

                if let label = label {
                    Info(label: label, value: value)
                } else {
                    Info(infoValue: value)
                }
            }.infoStyle(.stacked)
        }
    }
}

#if DEBUG
struct ImageLabel_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            ImageLabel(image: .url(URL(string: "https://picsum.photos/200")!),
                       label: "Label",
                       value: "Value")
            ImageLabel(image: .url(URL(string: "https://picsum.photos/200")!),
                       value: "Value")
            ImageLabel(image: .url(URL(string: "https://picsum.photos/200")!),
                       label: "Label is a long text and it will be truncated",
                       value: "Value is a long text and it will be truncated")
            ImageLabel(image: .url(URL(string: "https://picsum.photos/200")!),
                       label: "Label is very long it should wrap over two lines",
                       value: "Value is very long it should wrap over two lines")
            .frame(maxWidth: 100, maxHeight: .infinity, alignment: .top)
            .multilineTextAlignment(.center)
        }.padding(.horizontal)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
