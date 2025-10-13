//
//  TopMangaParameter.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/13.
//

import Foundation

public struct TopMangaParameter: Sendable {
    public var type: MangaType?
    public var filter: Filter?
    public var page: Int
    public var limit: Int?

    public init(
        type: MangaType? = nil,
        filter: Filter? = nil,
        page: Int = 1,
        limit: Int? = nil
    ) {
        self.type = type
        self.filter = filter
        self.page = page
        self.limit = limit
    }
}

public extension TopMangaParameter {
    enum MangaType: String, CaseIterable, Sendable {
        case manga
        case novel
        case lightnovel
        case oneshot
        case doujin
        case manhwa
        case manhua
    }
    
    enum Filter: String, CaseIterable, Sendable {
        case publishing
        case upcoming
        case bypopularity
        case favorite
    }
}
