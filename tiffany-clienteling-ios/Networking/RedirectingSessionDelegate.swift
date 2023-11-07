//
//  RedirectingSessionDelegate.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 08/11/2023.
//

import Foundation
import Moya
import Alamofire

class RedirectingSessionDelegate: SessionDelegate {
    private let statusCodes: Set<Int>
    
    init(statusCodes: Set<Int>) {
        self.statusCodes = statusCodes
        super.init()
    }
    /// Here we check if the response status code is one of the `statusCodes` provided, and if so we are calling `super.urlSession(_,task:, didCompleteWithError:)`
    /// with a new error
    override func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        if let response = task.response as? HTTPURLResponse, self.statusCodes.contains(response.statusCode) {
            let newError = MoyaError.statusCode(Response(statusCode: response.statusCode, data: Data()))
            super.urlSession(session,
                             task: task,
                             didCompleteWithError: error ?? newError)
        } else {
            super.urlSession(session, task: task, didCompleteWithError: error)
        }
    }
}

