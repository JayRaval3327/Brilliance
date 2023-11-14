//
//  SMSImageManager.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 06/07/2023.
//

import Foundation
import UIKit
import Kingfisher
import Combine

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

    private var images: [Data] = []
    
    func retrieveFromCacheAndSave(_ urls: [URL]) {
        self.images = urls.compactMap {
            self.getCacheAsData(cacheKey: $0.cacheKey)
        }
    }
    
    func downloadAndSave(urls: [URL], completionHandler: @escaping () -> Void) {
        Task {
            do {
                defer { completionHandler() }
                let images = try await withThrowingTaskGroup(of: Data.self) { group in
                    for url in urls {
                        group.addTask {
                            try await URLSession.shared.data(from: url).0
                        }
                    }
                    return try await group.reduce(into: []) { $0.append($1) }
                }
                self.images = images
            } catch {
                self.retrieveFromCacheAndSave(urls)
            }
        }
    }

    func saveCaches(items: [CacheItem]) {
        self.images = items.map(\.url).compactMap {
            self.getCacheAsData(cacheKey: $0.cacheKey)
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
        return self.images
    }
    
    func getCurrentImages() -> [UIImage] {
        let images = self.images.compactMap {
            UIImage(data: $0)
        }
        return images
    }
        
    private func getCacheAsData(cacheKey: String) -> Data? {
        let diskStorage = KingfisherManager.shared.cache.diskStorage
        let cacheFileURL = diskStorage.cacheFileURL(forKey: cacheKey)
        do {
            let cachedData = try Data(contentsOf: cacheFileURL)
            return cachedData
        } catch {
            print("Error retrieving cached data: \(error)")
            return nil
        }
    }
}
