//
//  Images.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

/// Images container holding various image formats
public struct Images: Decodable, Sendable {
    public let jpg: ImageURL
    public let webp: ImageURL
    
    public init(jpg: ImageURL, webp: ImageURL) {
        self.jpg = jpg
        self.webp = webp
    }
}

/// Image URL model for different image sizes
public struct ImageURL: Decodable, Sendable {
    public let imageUrl: String
    public let smallImageUrl: String?
    public let largeImageUrl: String?
    
    public init(imageUrl: String, smallImageUrl: String?, largeImageUrl: String?) {
        self.imageUrl = imageUrl
        self.smallImageUrl = smallImageUrl
        self.largeImageUrl = largeImageUrl
    }
}
