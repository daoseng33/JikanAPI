//
//  JikanEndPoint.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation
import Alamofire

/// Enum to manage all Jikan API endpoints
public enum JikanEndpoint: Sendable {
    public static let baseURL = "https://api.jikan.moe/v4"
    
    case topAnime(parameter: TopAnimeParameter)
    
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
    
    var parameters: [String: String]? {
        switch self {
        case .topAnime(let parameter):
            var params: [String: String] = ["page": String(parameter.page)]
            
            if let limit = parameter.limit {
                params["limit"] = String(limit)
            }
            
            if let type = parameter.type {
                params["type"] = type.rawValue
            }
            
            if let filter = parameter.filter {
                params["filter"] = filter.rawValue
            }
            
            if let rating = parameter.rating {
                params["rating"] = rating.rawValue
            }
            
            if let sfw = parameter.sfw {
                params["sfw"] = sfw ? "true" : "false"
            }
            
            return params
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

