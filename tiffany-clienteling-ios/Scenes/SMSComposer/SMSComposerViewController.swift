// 
//  SMSComposerViewController.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 21/05/2023.
//

import UIKit
import MaisonKit
import MessageUI

final class SMSComposerViewController: MFMessageComposeViewController, MFMessageComposeViewControllerDelegate, UINavigationControllerDelegate {

    var viewModel: SMSComposerViewModel!

    // For some reason, setting the delegate in `viewDidLoad` gets reset at some point.
    // Set it here and the delegate methods work.
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        self.messageComposeDelegate = self
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.viewModel.logViewAnalytics()
    }
    
    func messageComposeViewController(_ controller: MFMessageComposeViewController, didFinishWith result: MessageComposeResult) {
        self.viewModel.didFinish(with: result, for: controller)
    }
    
    func attachAssetsIfPossible(assets: [Data]) {
        guard Self.canSendText() else { return }
        for (index, data) in assets.enumerated() {
            switch data.format() {
            case .gif:
                self.addAttachmentData(data, typeIdentifier: "image/gif", filename: "\(index).gif")
            case .other:
                self.addAttachmentData(data, typeIdentifier: "image/png", filename: "\(index).png")
            }
        }
    }
}
