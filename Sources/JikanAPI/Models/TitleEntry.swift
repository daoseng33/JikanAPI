//
//  TitleEntry.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

public struct TitleEntry: Decodable, Sendable {
    public let type: String
    public let title: String
    
    public init(type: String, title: String) {
        self.type = type
        self.title = title
    }
}
