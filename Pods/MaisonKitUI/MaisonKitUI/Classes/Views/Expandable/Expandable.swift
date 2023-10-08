// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view that displays a small excerpt of the whole text, with a button on the trailing edge
/// of the view to expand the view completely. Once the view has been expanded it cannot
/// be contracted again.
public struct Expandable: View {

    @State private var isExpanded = false
    // Indicates whether the text has been truncated in its display.
    @State private var isTruncated: Bool = true

    private let text: String
    private let expandButtonTitle: String
    private let lineLimit: Int

    /// Creates a new `Expandable` component.
    /// - Parameters:
    ///   - text: the text to display. This string will be cut at the beginning.
    ///   - expandButtonTitle: The title of the button to show the whole content.
    ///   The recommendation here is to use a small word, like "more" in English.
    ///   - lineLimit: The number of lines from the main text that will be shown when the text is contracted.
    public init(text: String,
                expandButtonTitle: String,
                lineLimit: Int = 1) {
        self.text = text
        self.lineLimit = lineLimit
        self.expandButtonTitle = expandButtonTitle
    }

    @ViewBuilder
    private var moreButton: some View {
        Button(action: {
            self.isExpanded = true
        }, label: {
            Text.title(self.expandButtonTitle)
        })
        .buttonStyle(.plain)
        .padding(.trailing, 4)
    }

    @ViewBuilder
    private var textView: some View {
        Text.body(self.text)
            .lineLimit(self.isExpanded ? nil : self.lineLimit)
    }

    public var body: some View {
        StylableGroup("expandable") {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .lastTextBaseline) {
                    self.textView
                        .background(self.textBackground)
                    if self.isTruncated {
                        Spacer(minLength: 2)
                        self.moreButton
                    }
                }
                .padding(.vertical, 8)
                .padding(.horizontal, 4)
                Divider()
            }
            .style("background")
        }
        .clipped()
        .animation(.easeOut, value: self.isExpanded)

    }

    private var textBackground: some View {
        // Render the limited text and measure its size
        self.textView
            .background(GeometryReader { displayedGeometry in

                // Create a ZStack with unbounded height to allow the inner Text as much
                // height as it likes, but no extra width.
                ZStack {
                    // Render the text without restrictions and measure its size
                    Text.body(self.text)
                        .background(GeometryReader { fullGeometry in
                            // And compare the two on appear and when the displayed geo changes
                            Color.clear
                                .onChange(of: displayedGeometry.size) { newSize in
                                    self.isTruncated = fullGeometry.size.height > newSize.height
                                }
                                .onAppear {
                                    self.isTruncated = fullGeometry.size.height > displayedGeometry.size.height
                                }
                        })
                }
                .frame(height: .greatestFiniteMagnitude)
            })
            .hidden() // Hide the background
    }
}

#if DEBUG
struct Expandable_Previews: PreviewProvider {
    // swiftlint:disable line_length
    static var previews: some View {
        VStack {
            Expandable(text: """
Sed ut perspiciatis, unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam eaque ipsa, quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt, explicabo. Nemo enim ipsam voluptatem, quia voluptas sit, aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos, qui ratione voluptatem sequi nesciunt, neque porro quisquam
""",
                       expandButtonTitle: "more")
            Expandable(text: """
Sed ut perspiciatis, unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam eaque ipsa, quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt, explicabo. Nemo enim ipsam voluptatem, quia voluptas sit, aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos, qui ratione voluptatem sequi nesciunt, neque porro quisquam
""",
                       expandButtonTitle: "more",
            lineLimit: 2)
            Expandable(text: "Hello", expandButtonTitle: "More")
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)

    }
    // swiftlint:enable line_length
}
#endif
