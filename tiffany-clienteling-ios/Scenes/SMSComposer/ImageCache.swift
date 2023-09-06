//
//  SMSImageManager.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 06/07/2023.
//

import Foundation
import UIKit
import Kingfisher

struct CacheItem {
    enum AssetType {
        case img, gif
    }
    let type: AssetType
    let url: URL
}

final class ImageCache {

    private init() {}

    static let shared = ImageCache()

    private var images: [UIImage] = []
    
    func saveCaches(_ urls: [URL]) {
        self.images = urls.compactMap {
            KingfisherManager.shared.cache.retrieveImageInMemoryCache(forKey: $0.cacheKey,
                                                                      options: [.scaleFactor(1)])
        }
    }
    func saveCaches(items: [CacheItem]) {
        self.images = items.map(\.url).compactMap {
            KingfisherManager.shared.cache.retrieveImageInMemoryCache(forKey: $0.cacheKey,
                                                                      options: [.scaleFactor(1)])
        }
    }
    private func downloadImage(from url: URL) async throws -> ImageLoadingResult {
        return try await withCheckedThrowingContinuation { continuation in
            let task = ImageDownloader.default.downloadImage(with: url, completionHandler: continuation.resume)
            if Task.isCancelled {
                task?.cancel()
            }
        }
    }
    
    func getCurrentImageDatas() -> [Data] {
        return self.images.compactMap { $0.pngData() }
    }
    
    func getCurrentImages() -> [UIImage] {
        return self.images
    }
}
