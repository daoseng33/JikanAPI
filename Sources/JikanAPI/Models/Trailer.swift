//
//  Trailer.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

public struct Trailer: Decodable, Sendable {
    public let youtubeId: String?
    public let url: String?
    public let embedUrl: String?
    public let images: TrailerImages?

    public init(youtubeId: String?, url: String?, embedUrl: String?, images: TrailerImages?) {
        self.youtubeId = youtubeId
        self.url = url
        self.embedUrl = embedUrl
        self.images = images
    }
}

public struct TrailerImages: Decodable, Sendable {
    public let imageUrl: String?
    public let smallImageUrl: String?
    public let mediumImageUrl: String?
    public let largeImageUrl: String?
    public let maximumImageUrl: String?

    public init(imageUrl: String?,
                smallImageUrl: String?,
                mediumImageUrl: String?,
                largeImageUrl: String?,
                maximumImageUrl: String?) {
        self.imageUrl = imageUrl
        self.smallImageUrl = smallImageUrl
        self.mediumImageUrl = mediumImageUrl
        self.largeImageUrl = largeImageUrl
        self.maximumImageUrl = maximumImageUrl
    }
}
