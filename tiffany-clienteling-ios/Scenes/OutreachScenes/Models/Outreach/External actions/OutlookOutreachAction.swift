// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

final class OutlookOutreachAction: OutreachExternalAction {
    func perform(withMessage outreachMessage: OutreachMessage) {
        guard let url = self.getURLToOpen(message: outreachMessage) else {
            outreachMessage.callback(.failure(OutlookOutreachError.couldNotOpenURL(message: outreachMessage.message)))
            return
        }
        UIApplication.shared.open(url, options: [:]) { success in
            if success {
                outreachMessage.callback(.success)
            } else {
                outreachMessage.callback(.failure(nil))
            }
        }
    }

    static func openAppStoreLink() {
        UIApplication.shared.open(URL(string: "itms-apps://apple.com/app/id951937596")!,
                                  options: [:],
                                  completionHandler: nil)
    }

    static var isAvailable: Bool {
        guard let url = URL(string: "ms-outlook://compose") else {
            return false
        }
        return UIApplication.shared.canOpenURL(url)
    }

    private func getURLToOpen(message: OutreachMessage) -> URL? {
        if let outlookURL = self.buildOutlookLinkURL(message: message),
           UIApplication.shared.canOpenURL(outlookURL) {
            return outlookURL
        }
        return nil
    }

    private func buildOutlookLinkURL(message: OutreachMessage) -> URL? {
        var components = URLComponents()
        components.scheme = "ms-outlook"
        components.host = "compose"
        let fixedMessage = message.message
            .replacingOccurrences(of: "<!DOCTYPE[^>]+>",
                                  with: "",
                                  options: .regularExpression)
            .replacingOccurrences(of: "<html[^>]+>",
                                  with: "<html>",
                                  options: .regularExpression)
        let queryItems = [
            URLQueryItem(name: "to", value: message.recipient),
            URLQueryItem(name: "subject", value: message.subject),
            URLQueryItem(name: "body", value: fixedMessage)
        ]

        components.queryItems = queryItems
        if let outlookUrl = components.url, UIApplication.shared.canOpenURL(outlookUrl) {
            return outlookUrl
        }
        return nil
    }
}

enum OutlookOutreachError: Error {
    case couldNotOpenURL(message: String)
}
