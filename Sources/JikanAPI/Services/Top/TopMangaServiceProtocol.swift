//
//  TopMangaServiceProtocol.swift
//  JikanAPI
//
//  Created by DAO on 2024/12/19.
//

import Foundation

public protocol TopMangaServiceProtocol {
    func fetchTopManga(parameter: TopMangaParameter) async throws -> TopMangaResponse
}
