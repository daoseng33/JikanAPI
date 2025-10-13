//
//  TopAnimeService.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

/// Service to fetch top anime data from Jikan API
public struct TopAnimeService: TopAnimeServiceProtocol {
    
    public init() {}
    
    /// Fetch top anime list for a given page
    /// - Parameter page: Page number for pagination
    /// - Returns: TopAnimeResponse object
    /// - Throws: Error from APIClient or decoding
    public func fetchTopAnime(parameter: TopAnimeParameter) async throws -> TopAnimeResponse {
        let endpoint = JikanEndpoint.topAnime(parameter: parameter)
        let response: TopAnimeResponse = try await APIClient.shared.request(endpoint)
        return response
    }
}
