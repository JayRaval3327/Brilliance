// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import Photos
import Combine

private enum Labels {
    static let saveAllMediaMenuAction = MKLocalizedString("catalog.contextual.menu.save.all.title",
                                                                         comment: "the title in a contextual menu to save all media when tapped")
    static let saveOneMediaMenuAction = MKLocalizedString("catalog.contextual.menu.save.one.title",
                                                                         comment: "the title in a contextual menu to save only one media when tapped")
    static let picturesDownloadFailedToastErrorTitle = MKLocalizedString("catalog.toast.error.pictures-download.title",
                                                                         comment: "Message to show on a toast view when a the pictures download has failed")
    // swiftlint:disable line_length
    static let openSettingsToastTitle = MKLocalizedString("catalog.toast.instructions.settings.title",
                                                      comment: "The title for the toast when a user has denied access to his photo library but the user change his mind and wants to open settings")
    // swiftlint:enable line_length
    static let photoSavedToastTitle = MKLocalizedString("catalog.toast.saving.success.title",
                                                      comment: "The title for the toast to tell the user saving is complete")
}

public extension MenuAction {

    /// Creates a new `MenuAction` that will be used for saving all image `URL` given into the photo library
    /// - Parameters:
    ///   - mediasURL: an Array of `URL` to save into the user gallery
    /// - Returns: an instance of `MenuAction` that will return the action for saving all image `URL` given into the photo library
    static func saveAllMediasToGalleryMenuAction(mediasURL: [URL]) -> MenuAction {
        let title = Labels.saveAllMediaMenuAction

        return self.saveAllMediasToGalleryAction(
            mediasURL: mediasURL,
            title: title,
            iconIdentifier: Self.buildIdentifier(withToken: "icon-share"))
    }
}

extension MenuAction {
    /// Creates a new `MenuAction` that will be used for saving one given image `URL` into the photo library
    /// - Parameters:
    ///   - mediaURL: an `URL` representing an image to save into the user gallery
    /// - Returns: an instance of `MenuAction` that will return the action for saving the given image `URL` into the photo library
    static func saveMediaToGalleryMenuAction(mediaURL: URL) -> MenuAction {
        let title = Labels.saveOneMediaMenuAction

        return self.saveAllMediasToGalleryAction(
            mediasURL: [mediaURL],
            title: title,
            iconIdentifier: Self.buildIdentifier(withToken: "icon-share"))
    }
}

private extension MenuAction {
    static func saveAllMediasToGalleryAction(
        mediasURL: [URL],
        title: String,
        iconIdentifier: StylistIdentifier = "icon-share") -> MenuAction {
            var subscription: AnyCancellable?
            let assetDownloader = AssetDownloader()

            return MenuAction(
                localizedTitle: title,
                imageIdentifier: iconIdentifier,
                action: {
                    subscription = assetDownloader.downloadAndSaveAssets(assetURLs: mediasURL)
                        .sink(receiveCompletion: { completion in
                            switch completion {
                            case .failure(let error):
                                switch error {
                                case AssetDownloader.AssetDownloaderError.accessDeniedToLibrary:
                                    ToastView.show(text: Labels.openSettingsToastTitle, onTap: ActionType.actionExecutor(action: {
                                        UIApplication.shared.openAppSettingsURL()
                                    }), style: .error)
                                default:
                                    ToastView.show(text: Labels.picturesDownloadFailedToastErrorTitle, style: .error)
                                }
                            case .finished:
                                ToastView.show(text: Labels.photoSavedToastTitle, style: .success)
                            }
                            subscription = withExtendedLifetime(subscription) { nil }
                        }, receiveValue: {_ in })
                })
    }
}
