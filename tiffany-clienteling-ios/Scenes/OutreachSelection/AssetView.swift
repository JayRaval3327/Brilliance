//
//  AssetView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/05/2023.
//

import SwiftUI
import MaisonKit



struct AssetView: View {
    
    let item: ImageSource
    let isSelected: Bool
    let contentMode: ContentMode
    let onTap: () -> Void
    
    private var checkboxIdentifier: StylistIdentifier {
        self.isSelected ? "icon-radio-selected" : "icon-radio"
    }
    
    
    private var mainBody: some View {
        MaisonKitImage(source: self.item)
            .aspectRatio(contentMode: self.contentMode)
//            .frame(height: 130)
            .overlay(alignment: .topTrailing) {
                MaisonKitImage(source: .styledImage(identifier: self.checkboxIdentifier))
                    .frame(width: 16, height: 16)
                    .padding()
            }
    }
    
    var body: some View {
        Button(action: self.onTap, label: {
            self.mainBody
        })
    }
}
// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct MediaTypeView: View {
    let source: MediaType
    let isPreviewMode: Bool
    
    init(source: MediaType, enableImageZoom: Bool = false, isPreviewMode: Bool = false) {
        self.source = source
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

