//
//  TestJSONLoader.swift
//  JikanAPITests
//
//  Created by DAO on 2024/12/19.
//

import Foundation

enum TestJSONLoader {
    enum LoaderError: Error, LocalizedError {
        case missingResource(String)
        
        var errorDescription: String? {
            switch self {
            case .missingResource(let name):
                return "Could not locate sample data file named \(name)."
            }
        }
    }
    
    static func data(forResource resource: String, withExtension ext: String = "json") throws -> Data {
        let fileName = "\(resource).\(ext)"
        guard let url = Bundle.module.url(forResource: resource, withExtension: ext) else {
            throw LoaderError.missingResource(fileName)
        }
        
        return try Data(contentsOf: url)
    }
}
