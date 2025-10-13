//
//  TopMangaService.swift
//  JikanAPI
//
//  Created by DAO on 2024/12/19.
//

import Foundation

/// Service to fetch top manga data from Jikan API
public struct TopMangaService: TopMangaServiceProtocol {
    
    public init() {}
    
    /// Fetch top manga list for a given page
    /// - Parameter parameter: Request configuration
    /// - Returns: TopMangaResponse object
    /// - Throws: Error from APIClient or decoding
    public func fetchTopManga(parameter: TopMangaParameter) async throws -> TopMangaResponse {
        let endpoint = JikanEndpoint.topManga(parameter: parameter)
        let response: TopMangaResponse = try await APIClient.shared.request(endpoint)
        return response
    }
}
