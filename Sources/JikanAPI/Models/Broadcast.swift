//
//  Broadcast.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

public struct Broadcast: Decodable, Sendable {
    public let day: String?
    public let time: String?
    public let timezone: String?
    public let string: String?
    
    public init(day: String?, time: String?, timezone: String?, string: String?) {
        self.day = day
        self.time = time
        self.timezone = timezone
        self.string = string
    }
}

