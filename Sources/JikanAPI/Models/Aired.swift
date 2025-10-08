//
//  Aired.swift
//  JikanAPI
//
//  Created by Ray Chen on 2025/10/8.
//

import Foundation

public struct Aired: Decodable, Sendable {
    public let from: String?
    public let to: String?
    public let prop: AiredProp?
    public let string: String?
    
    public init(from: String?, to: String?, prop: AiredProp?, string: String?) {
        self.from = from
        self.to = to
        self.prop = prop
        self.string = string
    }
}

public struct AiredProp: Decodable, Sendable {
    public let from: AiredDateParts?
    public let to: AiredDateParts?
    
    public init(from: AiredDateParts?, to: AiredDateParts?) {
        self.from = from
        self.to = to
    }
}

public struct AiredDateParts: Decodable, Sendable {
    public let day: Int?
    public let month: Int?
    public let year: Int?
    
    public init(day: Int?, month: Int?, year: Int?) {
        self.day = day
        self.month = month
        self.year = year
    }
}
