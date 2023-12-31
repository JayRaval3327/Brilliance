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
        controller.viewModel = SMSComposerViewModel(onDone: self.onDone)
        controller.recipients = self.messageData.recipients
        controller.body = self.messageData.content
        controller.attachAssetsIfPossible(assets: self.messageData.assets)
    }
}
