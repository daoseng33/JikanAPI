//
//  Manga.swift
//  JikanAPI
//
//  Created by DAO on 2024/12/19.
//

import Foundation

public struct Manga: Decodable, Sendable {
    public let malId: Int
    public let url: String
    public let images: Images
    public let approved: Bool?
    public let titles: [TitleEntry]?
    public let title: String
    public let titleEnglish: String?
    public let titleJapanese: String?
    public let titleSynonyms: [String]?
    public let type: String?
    public let chapters: Int?
    public let volumes: Int?
    public let status: String?
    public let publishing: Bool?
    public let published: Aired?
    public let score: Double?
    public let scoredBy: Int?
    public let rank: Int?
    public let popularity: Int?
    public let members: Int?
    public let favorites: Int?
    public let synopsis: String?
    public let background: String?
    public let authors: [MalEntity]?
    public let serializations: [MalEntity]?
    public let genres: [MalEntity]?
    public let explicitGenres: [MalEntity]?
    public let themes: [MalEntity]?
    public let demographics: [MalEntity]?
    
    public init(
        malId: Int,
        url: String,
        images: Images,
        approved: Bool?,
        titles: [TitleEntry]?,
        title: String,
        titleEnglish: String?,
        titleJapanese: String?,
        titleSynonyms: [String]?,
        type: String?,
        chapters: Int?,
        volumes: Int?,
        status: String?,
        publishing: Bool?,
        published: Aired?,
        score: Double?,
        scoredBy: Int?,
        rank: Int?,
        popularity: Int?,
        members: Int?,
        favorites: Int?,
        synopsis: String?,
        background: String?,
        authors: [MalEntity]?,
        serializations: [MalEntity]?,
        genres: [MalEntity]?,
        explicitGenres: [MalEntity]?,
        themes: [MalEntity]?,
        demographics: [MalEntity]?
    ) {
        self.malId = malId
        self.url = url
        self.images = images
        self.approved = approved
        self.titles = titles
        self.title = title
        self.titleEnglish = titleEnglish
        self.titleJapanese = titleJapanese
        self.titleSynonyms = titleSynonyms
        self.type = type
        self.chapters = chapters
        self.volumes = volumes
        self.status = status
        self.publishing = publishing
        self.published = published
        self.score = score
        self.scoredBy = scoredBy
        self.rank = rank
        self.popularity = popularity
        self.members = members
        self.favorites = favorites
        self.synopsis = synopsis
        self.background = background
        self.authors = authors
        self.serializations = serializations
        self.genres = genres
        self.explicitGenres = explicitGenres
        self.themes = themes
        self.demographics = demographics
    }
    
    private enum CodingKeys: String, CodingKey {
        case malId = "mal_id"
        case url
        case images
        case approved
        case titles
        case title
        case titleEnglish = "title_english"
        case titleJapanese = "title_japanese"
        case titleSynonyms = "title_synonyms"
        case type
        case chapters
        case volumes
        case status
        case publishing
        case published
        case score
        case scoredBy = "scored_by"
        case rank
        case popularity
        case members
        case favorites
        case synopsis
        case background
        case authors
        case serializations
        case genres
        case explicitGenres = "explicit_genres"
        case themes
        case demographics
    }
}
