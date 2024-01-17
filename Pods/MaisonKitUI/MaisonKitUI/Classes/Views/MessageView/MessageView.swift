// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A `MessageView` with image, title, subtitle and buttons.
public struct MessageView: View {

    /// The MessageView image.
    private let image: ImageSource
    /// The MessageView  title.
    private let title: String
    /// The MessageView subtitle.
    private let subtitle: String?
    /// The  accessory used to hold any type of views
    private let accessory: (any View)?

    /// Creates a new `MessageView` with image, title, subtitle and buttons.
    /// - Parameters:
    ///   - image: Will be used to show an image at the top of the MessageView.
    ///   - title: Will be used as a main title in the MessageView.
    ///   - subtitle: `Optional`. Will be used as subtitle of the MessageView. Defaults to `nil`.
    ///   - buttons: The buttons to be added to the view. These buttons will be styled as `.tertiary`
    public init<T: View>(image: ImageSource,
                         title: String,
                         subtitle: String? = nil,
                         buttons: [T]) {
        self.image = image
        self.title = title
        self.subtitle = subtitle
        self.accessory = {
            HStack(spacing: 10) {
                ForEach(0..<buttons.count, id: \.self) { index in
                    buttons[index]
                }
            }.buttonStyle(.tertiary)
        }()
    }

    /// Creates a new `MessageView` with image, title, subtitle.
    /// - Parameters:
    ///   - image: Will be used to show an image at the top of the MessageView.
    ///   - title: Will be used as a main title in the MessageView.
    ///   - subtitle: `Optional`. Will be used as subtitle of the MessageView. Defaults to `nil`.
    public init(image: ImageSource,
                title: String,
                subtitle: String? = nil) {
        self.image = image
        self.title = title
        self.subtitle = subtitle
        self.accessory = nil
    }

    public var body: some View {
        StylableGroup("message-view") {
            VStack(alignment: .center, spacing: 10) {
                MaisonKitImage(source: image)
                    .frame(width: 60, height: 60)
                Text.title(self.title)
                    .fixedSize(horizontal: false, vertical: true)
                if let subtitle {
                    Text.subtitle(subtitle)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if let accessory {
                    accessory.eraseToAnyView()
                        .padding(.top, 5)
                }
            }
            .style("background")
        }
        .accessibilityLabel("Message View")
        .accessibilityValue("\(self.title) \(self.subtitle ?? "")")
    }
}

#if DEBUG
struct MessageView_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            MessageView(image: .system(name: "star"),
                        title: "empty result",
                        subtitle: "no data has been provided",
                        buttons: [
                            Button(title: "Label", action: { })
                        ])
        }
        .fixedSize()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }

}
#endif
