//
//  TopAnimeService.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

/// Service to fetch top anime data from Jikan API
public struct TopAnimeService {
    
    public init() {}
    
    /// Fetch top anime list for a given page
    /// - Parameter page: Page number for pagination
    /// - Returns: TopAnimeResponse object
    /// - Throws: Error from APIClient or decoding
    public func fetchTopAnime(page: Int) async throws -> TopAnimeResponse {
        let endpoint = JikanEndpoint.topAnime(page: page)
        let response: TopAnimeResponse = try await APIClient.shared.request(endpoint)
        return response
    }
}

// MARK: - Top Anime Response
public struct TopAnimeResponse: Decodable, Sendable {
    public let data: [Anime]
    public let pagination: Pagination
}
