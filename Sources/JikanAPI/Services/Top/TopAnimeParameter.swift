//
//  TopAnimeParameter.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/9.
//

import Foundation

public struct TopAnimeParameter: Sendable {
    public var type: AnimeType?
    public var filter: Filter?
    public var rating: Rating?
    public var sfw: Bool?
    public var page: Int
    public var limit: Int?
    
    public init(
        type: AnimeType? = nil,
        filter: Filter? = nil,
        rating: Rating? = nil,
        sfw: Bool? = nil,
        page: Int = 1,
        limit: Int? = nil
    ) {
        self.type = type
        self.filter = filter
        self.rating = rating
        self.sfw = sfw
        self.page = page
        self.limit = limit
    }
}

public extension TopAnimeParameter {
    enum AnimeType: String, CaseIterable, Sendable {
        case tv
        case movie
        case ova
        case special
        case ona
        case music
        case cm
        case pv
        case tv_special
    }
    
    enum Filter: String, CaseIterable, Sendable {
        case airing
        case upcoming
        case bypopularity
        case favorite
    }
    
    enum Rating: String, CaseIterable, Sendable {
        case g
        case pg
        case pg13
        case r17
        case r
        case rx
    }
}

