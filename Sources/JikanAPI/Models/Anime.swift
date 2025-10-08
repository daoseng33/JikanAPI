//
//  Anime.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

public struct Anime: Decodable, Sendable {
    public let malId: Int
    public let url: String
    public let images: Images
    public let trailer: Trailer?
    public let approved: Bool?
    public let titles: [TitleEntry]?
    public let title: String
    public let titleEnglish: String?
    public let titleJapanese: String?
    public let titleSynonyms: [String]?
    public let type: String?
    public let source: String?
    public let episodes: Int?
    public let status: String?
    public let airing: Bool?
    public let aired: Aired?
    public let duration: String?
    public let rating: String?
    public let score: Double?
    public let scoredBy: Int?
    public let rank: Int?
    public let popularity: Int?
    public let members: Int?
    public let favorites: Int?
    public let synopsis: String?
    public let background: String?
    public let season: String?
    public let year: Int?
    public let broadcast: Broadcast?
    public let producers: [MalEntity]?
    public let licensors: [MalEntity]?
    public let studios: [MalEntity]?
    public let genres: [MalEntity]?
    public let explicitGenres: [MalEntity]?
    public let themes: [MalEntity]?
    public let demographics: [MalEntity]?
    
    public init(
        malId: Int,
        url: String,
        images: Images,
        trailer: Trailer?,
        approved: Bool?,
        titles: [TitleEntry]?,
        title: String,
        titleEnglish: String?,
        titleJapanese: String?,
        titleSynonyms: [String]?,
        type: String?,
        source: String?,
        episodes: Int?,
        status: String?,
        airing: Bool?,
        aired: Aired?,
        duration: String?,
        rating: String?,
        score: Double?,
        scoredBy: Int?,
        rank: Int?,
        popularity: Int?,
        members: Int?,
        favorites: Int?,
        synopsis: String?,
        background: String?,
        season: String?,
        year: Int?,
        broadcast: Broadcast?,
        producers: [MalEntity]?,
        licensors: [MalEntity]?,
        studios: [MalEntity]?,
        genres: [MalEntity]?,
        explicitGenres: [MalEntity]?,
        themes: [MalEntity]?,
        demographics: [MalEntity]?
    ) {
        self.malId = malId
        self.url = url
        self.images = images
        self.trailer = trailer
        self.approved = approved
        self.titles = titles
        self.title = title
        self.titleEnglish = titleEnglish
        self.titleJapanese = titleJapanese
        self.titleSynonyms = titleSynonyms
        self.type = type
        self.source = source
        self.episodes = episodes
        self.status = status
        self.airing = airing
        self.aired = aired
        self.duration = duration
        self.rating = rating
        self.score = score
        self.scoredBy = scoredBy
        self.rank = rank
        self.popularity = popularity
        self.members = members
        self.favorites = favorites
        self.synopsis = synopsis
        self.background = background
        self.season = season
        self.year = year
        self.broadcast = broadcast
        self.producers = producers
        self.licensors = licensors
        self.studios = studios
        self.genres = genres
        self.explicitGenres = explicitGenres
        self.themes = themes
        self.demographics = demographics
    }
}
