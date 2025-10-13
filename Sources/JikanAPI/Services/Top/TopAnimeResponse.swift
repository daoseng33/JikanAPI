//
//  TopAnimeResponse.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/9.
//

import Foundation

public struct TopAnimeResponse: Decodable, Sendable {
    public let data: [Anime]
    public let pagination: Pagination
}
