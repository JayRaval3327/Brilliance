//
//  FirebaseNetworkLogger.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 08/01/2024.
//

import Foundation
import FirebaseCore
import Moya
import FirebasePerformance

typealias MetricPath = String

final class FirebaseNetworkLogger: PluginType {
    private var metrics: [MetricPath: HTTPMetric] = [:]
    private let concurrentQueue = DispatchQueue(label: "firebase metrics logger", attributes: .concurrent)

    func didReceive(_ result: Result<Response, MoyaError>, target: TargetType) {
        self.concurrentQueue.sync {
            guard let metric = self.metrics[target.path] else { return }
            if let response = result.value {
                metric.responseCode = response.statusCode
            }
            metric.stop()
        }
    }
    
    func willSend(_ request: RequestType, target: TargetType) {
        guard let url = request.request?.url else { return }
        let metric = HTTPMetric(url: url, httpMethod: HTTPMethod(from: target.method))
        metric?.setValue(target.path, forAttribute: Attribute.path)
        metric?.start()
        self.concurrentQueue.async(flags: .barrier) { [weak self] in
            self?.metrics[target.path] = metric
        }
    }
    
    private enum Attribute {
        static let path = "path"
    }
}

final class FirebaseNetworkingPerformanceTracer: PluginType {
    private var traces: [MetricPath: Trace] = [:]
    func didReceive(_ result: Result<Response, MoyaError>, target: TargetType) {
        let trace = self.traces[target.path]
        if let response = result.value {
            trace?.setValue("\(response.statusCode)", forAttribute: "ResponseCode")
        }
        trace?.stop()
    }
    func willSend(_ request: RequestType, target: TargetType) {
        let trace = Performance.startTrace(name: target.path)
        trace?.start()
        self.traces[target.path] = trace
    }
}

extension HTTPMethod {
    init(from method: Moya.Method) {
        switch method {
        case .delete:
            self = .delete
        case .get:
            self = .get
        case .put:
            self = .put
        case .post:
            self = .post
        case .options:
            self = .options
        case .head:
            self = .head
        case .connect:
            self = .connect
        case .patch:
            self = .patch
        case .trace:
            self = .trace
        default:
            self = .get
        }
    }
}
