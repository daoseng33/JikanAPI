//
//  Pagination.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

/// Pagination information for API response
public struct Pagination: Decodable, Sendable {
    public let lastVisiblePage: Int
    public let hasNextPage: Bool
    public let currentPage: Int
    public let items: PaginationItems
    
    public init(lastVisiblePage: Int, hasNextPage: Bool, currentPage: Int, items: PaginationItems) {
        self.lastVisiblePage = lastVisiblePage
        self.hasNextPage = hasNextPage
        self.currentPage = currentPage
        self.items = items
    }
}

/// Pagination items count
public struct PaginationItems: Decodable, Sendable {
    public let count: Int
    public let total: Int
    public let perPage: Int
    
    public init(count: Int, total: Int, perPage: Int) {
        self.count = count
        self.total = total
        self.perPage = perPage
    }
}
