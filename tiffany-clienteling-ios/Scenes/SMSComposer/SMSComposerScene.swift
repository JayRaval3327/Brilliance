// 
//  SMSComposerScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 21/05/2023.
//
import MaisonKit
import Foundation
import MessageUI

/// Holds the informations related to a message
struct MessageData {
    let recipients: [String]
    let content: String
    let assets: [Data]
    /// Creates an instance of `MessageData`
    /// - Parameters:
    ///   - recipients: The recipients of the message
    ///   - content: The content of the message
    ///   - assets: an array of `Data`'s that represents images or gif assets
    init(recipients: [String], content: String, assets: [Data]) {
        self.recipients = recipients
        self.content = content
        self.assets = assets
    }
}

struct SMSComposerScene: Scene {

    private let messageData: MessageData
    private let onDone: (UIViewController, CancellableResult) -> Void

    init(messageData: MessageData, onDone: @escaping (UIViewController, CancellableResult) -> Void) {
        self.messageData = messageData
        self.onDone = onDone
    }

    func createViewController() -> SMSComposerViewController {
        return SMSComposerViewController()
    }

    func configure(controller: SMSComposerViewController,
                   using factory: SceneFactory) {
        controller.recipients = self.messageData.recipients
        controller.body = self.messageData.content
        controller.attachAssetsIfPossible(assets: self.messageData.assets)
        controller.viewModel = SMSComposerViewModel(onDone: self.onDone)
    }
}
