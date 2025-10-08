//
//  JikanEndPoint.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation
import Alamofire

/// Enum to manage all Jikan API endpoints
public enum JikanEndpoint {
    public static let baseURL = "https://api.jikan.moe/v4"
    
    case topAnime(page: Int)
    
    // Base path without query string
    private var path: String {
        switch self {
        case .topAnime:
            return "/top/anime"
        }
    }
    
    // Full URL string (without manual query composition)
    var url: String {
        return "\(JikanEndpoint.baseURL)\(path)"
    }
    
    // HTTP method for the endpoint
    var method: HTTPMethod {
        switch self {
        case .topAnime:
            return .get
        }
    }
    
    // URL or body parameters for the request
    var parameters: Parameters? {
        switch self {
        case .topAnime(let page):
            return ["page": page]
        }
    }
    
    // Additional headers for the request
    var headers: HTTPHeaders? {
        switch self {
        case .topAnime:
            return nil
        }
    }
    
    // Encoding for the request (endpoint-defined)
    var encoding: ParameterEncoding {
        switch self {
        case .topAnime:
            return URLEncoding.default
        }
    }
}
