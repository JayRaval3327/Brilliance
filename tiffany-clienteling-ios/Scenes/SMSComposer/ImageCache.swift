//
//  SMSImageManager.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 06/07/2023.
//

import Foundation
import UIKit

final class ImageCache {
    private init() {}
    static let shared = ImageCache()
    private var images: [UIImage] = []
    
    func downloadAndSave(_ urls: [URL]) async {
        let images = try? await withThrowingTaskGroup(of: UIImage?.self, returning: [UIImage].self) { group in
            for assetURL in urls {
                group.addTask {
                    let (data, _) = try await URLSession.shared.data(from: assetURL)
                    return UIImage(data: data)
                }
            }
            return try await group.reduce(into: []) {
                $0.append($1)
            }
            .compactMap { $0 }
        }
        self.saveCurrentImages(images: images ?? [])
    }
    
    func saveCurrentImages(images: [UIImage]) {
        self.images = images
    }
    
    func getCurrentImageDatas() -> [Data] {
        return self.images.compactMap { $0.pngData() }
    }
    
    func getCurrentImages() -> [UIImage] {
        return self.images
    }
}
