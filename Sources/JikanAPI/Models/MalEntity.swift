//
//  MalEntity.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

public struct MalEntity: Decodable, Sendable {
    public let malId: Int
    public let type: String?
    public let name: String
    public let url: String
    
    public init(malId: Int, type: String?, name: String, url: String) {
        self.malId = malId
        self.type = type
        self.name = name
        self.url = url
    }
}
