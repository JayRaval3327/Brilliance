// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view with a customisable header and a horizontally scrolling content
/// Usually used for displaying images or other content that has a limited length
public struct Carousel<Header: View, Content: View>: View {

    private let header: Header?
    private let content: Content
    @Environment(\.carouselModifier) private var path

    /// Creates a new `Carousel` with the given `Header` and `Content` closures.
    /// - Parameters:
    ///   - header: A closure to create the view that will be used as a header for this carousel
    ///   - content: A closure to create the view that will be used as the content for this carousel.
    ///   The content will be enclosed in a horizontally-scrolling stack.
    public init(@ViewBuilder header: () -> Header, @ViewBuilder content: () -> Content) {
        self.header = header()
        self.content = content()
    }

    public var body: some View {
        StylableGroup(self.path.map { $0.identifier.within("carousel").description } ?? "carousel") {
            VStack(spacing: 0) {
                self.header
                ScrollView(.horizontal, showsIndicators: false) {
                    self.content
                }
            }
            .padding(.bottom, 10)
            .style("background")
        }
    }
}

public extension Carousel where Header == Never {
    /// Creates a new `Carousel` with an no header and a content closure
    /// - Parameters:
    ///   - content: A closure to create the view that will be used as the content for this carousel.
    ///   The content will be enclosed in a horizontally-scrolling stack.
    init(@ViewBuilder content: () -> Content) {
        self.header = nil
        self.content = content()
    }
}

#if DEBUG
struct Carousel_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView {
            VStack {
                MaisonKitUI.Divider(title: "No title")
                Carousel(content: self.tiles)
                MaisonKitUI.Divider(title: "Large tiles")
                Carousel(content: self.tiles)
                    .carouselTileSize(.largeTileSize)
                    .carouselModifier(.large)
                MaisonKitUI.Divider(title: "Custom size")
                Carousel(content: self.tiles)
                    .carouselTileSize(CGSize(width: 50, height: 180))
                MaisonKitUI.Divider(title: "Compact with title")
                Carousel(title: "Title", content: self.images)
                    .carouselModifier(.compact)
                MaisonKitUI.Divider(title: "Compact")
                Carousel(content: self.images)
                    .carouselModifier(.compact)
                MaisonKitUI.Divider(title: "Custom view")
                Carousel(content: {
                    HStack {
                        Group {
                            Color.red
                            Color.yellow
                            Color.blue
                            Color.orange
                            Color.black
                        }.frame(width: 50, height: 50)
                    }
                })
                MaisonKitUI.Divider(title: "Custom header & view")
                Carousel(header: {
                    HStack {
                        Text.title("HELLO")
                        MaisonKitImage(source: .system(name: "star")).frame(width: 40, height: 40)
                        Spacer()
                    }
                }, content: {
                    HStack {
                        Group {
                            Color.red
                            Color.yellow
                            Color.blue
                            Color.orange
                            Color.black
                        }.frame(width: 50, height: 50)
                    }
                })
            }
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }

    private static var tiles: [CarouselTile] {
        return (0..<20).map {
            let data = Tile.Data(image: .system(name: "star"),
                                 title: "Title \($0)",
                                 subtitle: "Subtitle \($0)",
                                 tag: "TAG")
            return CarouselTile(tile: data)
        }
    }

    private static var images: [CarouselImage] {
        return (0..<20).map { _ in
            return CarouselImage(source: ImageSource.system(name: "star"))
        }
    }
}
#endif
