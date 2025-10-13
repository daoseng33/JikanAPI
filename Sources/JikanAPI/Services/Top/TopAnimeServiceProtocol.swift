//
//  TopAnimeServiceProtocol.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/9.
//

import Foundation

public protocol TopAnimeServiceProtocol {
    func fetchTopAnime(parameter: TopAnimeParameter) async throws -> TopAnimeResponse
}
