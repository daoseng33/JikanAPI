//
//  JikanAPIClient.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation
import Alamofire

/// APIClient encapsulates Alamofire request logic with async/await support
actor APIClient {
    static let shared = APIClient()
    
    private init() {}
    
    /// Generic request method to fetch and decode data from given endpoint
    /// - Parameter endpoint: JikanEndpoint to request
    /// - Returns: Decoded data of generic type T conforming to Decodable
    /// - Throws: AFError or decoding errors
    func request<T: Decodable>(_ endpoint: JikanEndpoint) async throws -> T {
        let urlString = endpoint.url
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let dataTask = AF.request(
            url,
            method: endpoint.method,
            parameters: endpoint.parameters,
            encoding: endpoint.encoding,
            headers: endpoint.headers
        )
        .validate()
        .serializingData()
        
        let response = await dataTask.response
        
        switch response.result {
        case .success(let data):
            do {
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                let decoded = try decoder.decode(T.self, from: data)
                return decoded
            } catch {
                throw error
            }
        case .failure(let error):
            throw error
        }
    }
}
