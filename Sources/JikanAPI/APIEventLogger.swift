//
//  APIEventLogger.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation
import Alamofire

#if DEBUG
final class APIEventLogger: EventMonitor {
    let queue = DispatchQueue(label: "com.jikanapi.apiEventLogger")

    func request(_ request: Request, didCreateInitialURLRequest urlRequest: URLRequest) {
        let method = urlRequest.method?.rawValue ?? "UNKNOWN"
        let urlString = urlRequest.url?.absoluteString ?? "nil"

        var log = "➡️ [REQUEST] \(method) \(urlString)"
        if let headers = urlRequest.allHTTPHeaderFields, !headers.isEmpty {
            log += "\nHeaders: \(headers)"
        }
        print(log)
    }

    // 簡單：解析完成後印出狀態碼/Headers/Response Body
    func request<Value: Sendable>(_ request: DataRequest, didParseResponse response: DataResponse<Value, AFError>) {
        let urlString = request.request?.url?.absoluteString ?? "nil"
        let status = response.response?.statusCode ?? -1
        var log = "⬅️ [RESPONSE] \(status) \(urlString)"

        if let headers = response.response?.allHeaderFields as? [String: Any], !headers.isEmpty {
            log += "\nHeaders: \(headers)"
        }

        switch response.result {
        case .success:
            if let data = response.data, !data.isEmpty {
                if let jsonObject = try? JSONSerialization.jsonObject(with: data),
                   let pretty = try? JSONSerialization.data(withJSONObject: jsonObject, options: [.prettyPrinted]),
                   let bodyString = String(data: pretty, encoding: .utf8) {
                    log += "\nBody: \(bodyString)"
                } else if let bodyString = String(data: data, encoding: .utf8) {
                    log += "\nBody: \(bodyString)"
                } else {
                    log += "\nBody: <\(data.count) bytes>"
                }
            }
        case .failure(let error):
            log += "\nError: \(error)"
            if let data = response.data, !data.isEmpty {
                if let bodyString = String(data: data, encoding: .utf8) {
                    log += "\nBody: \(bodyString)"
                } else {
                    log += "\nBody: <\(data.count) bytes>"
                }
            }
        }
        print(log)
    }
}
#else
final class APIEventLogger: EventMonitor {
    let queue = DispatchQueue(label: "com.jikanapi.apiEventLogger")
}
#endif
