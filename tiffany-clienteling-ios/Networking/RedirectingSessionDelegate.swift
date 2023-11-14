//
//  RedirectingSessionDelegate.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 08/11/2023.
//
import Foundation
import Alamofire
import os

class RedirectingSessionDelegate: SessionDelegate {
    private let statusCodes: Set<Int>
    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier!,
        category: String(describing: RedirectingSessionDelegate.self)
    )
    init(statusCodes: Set<Int> = RetryPolicy.defaultRetryableHTTPStatusCodes) {
        self.statusCodes = statusCodes
        super.init()
    }
    /// Here we check if the response status code is one of the `statusCodes` provided, and if so we are calling `super.urlSession(_,task:, didCompleteWithError:)`
    /// with a new error
    override func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        if let response = task.response as? HTTPURLResponse, self.statusCodes.contains(response.statusCode) {
        #if DEBUG
            let urlString = task.currentRequest?.url?.absoluteString ?? ""
            Self.logger.error("\(urlString) responded with error (status code: \(response.statusCode)), Retrying...")
        #endif
            return super.urlSession(session, task: task, didCompleteWithError: error ?? URLError(.badServerResponse))
        }
        return super.urlSession(session, task: task, didCompleteWithError: error)
    }
}
