// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import MaisonKit
import StylableSwiftUI
import Kingfisher

struct MediaTypeView: View {
    let source: ExtendedMediaType
    let enableImageZoom: Bool
    let isPreviewMode: Bool

    init(source: ExtendedMediaType, enableImageZoom: Bool = false, isPreviewMode: Bool = false) {
        self.source = source
        self.enableImageZoom = enableImageZoom
        self.isPreviewMode = isPreviewMode
    }

    var body: some View {
        Group {
            if self.isPreviewMode {
                self.buildThumbnail()
            } else {
                switch self.source {
                case .image(let image):
                    MaisonKitImage(source: image)
                case .video(let video, _):
                    MaisonKitVideo(source: video, isMuted: true)
                case .gif(let url):
                    KFAnimatedImage(url)
                        .placeholder({ Color.clear.style("image[loading]/background") })
                }
            }
        }
        .clipped()
    }

    @ViewBuilder
    private func buildThumbnail() -> some View {
        switch source {
        case .video(_, let thumbnailSource):
            self.videoThumbnailView(thumbnailSource: thumbnailSource)
                .overlay(self.videoOverlayView())
        case .image(let thumbnailSource):
            MaisonKitImage(source: thumbnailSource)
        case .gif(let url):
            MaisonKitImage(source: .url(url))
        }
    }

    @ViewBuilder
    private func videoThumbnailView(thumbnailSource: ImageSource?) -> some View {
        if let thumbnail = thumbnailSource {
            MaisonKitImage(source: thumbnail)
        } else {
            Color.clear
        }
    }

    @ViewBuilder
    private func videoOverlayView() -> some View {
        MaisonKitImage(source: .styledImage(identifier: "icon-play-video"))
            .frame(width: 40, height: 40)
    }
}
/// A definition of a media type; usually an image or a video. But perhaps in the future something like audio too.
enum ExtendedMediaType {
    /// An image media type, defined by the associated `ImageSource`
    case image(source: ImageSource)
    /// A gif image media type
    case gif(url: URL)
    /// A video media type, defined by a source (`VideoSource`) and a preview/thhumbnail defined by an `ImageSource`
    case video(source: VideoSource, preview: ImageSource?)
}

extension ExtendedMediaType {
    var thumbnailSource: ImageSource? {
        switch self {
        case .image(let source):
            return source
        case .video(_, let preview):
            return preview
        case .gif(let url):
            return .url(url)
        }
    }

    /// `Optional`. Return the `URL` if any contained in the `ImageSource` or `VideoSource`
    var url: URL? {
        switch self {
        case .image(let source):
            switch source {
            case .url(let url):
                return url
            default:
                return nil
            }
        case .video(let source, _):
            switch source {
            case .url(let url):
                return url
            default:
                return nil
            }
        case .gif(let url):
            return url
        }
    }
}
