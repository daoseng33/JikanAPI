//
//  TopMangaResponse.swift
//  JikanAPI
//
//  Created by DAO on 2024/12/19.
//

import Foundation

public struct TopMangaResponse: Decodable, Sendable {
    public let data: [Manga]
    public let pagination: Pagination
}
