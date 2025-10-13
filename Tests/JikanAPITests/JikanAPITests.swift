import Foundation
import Testing
@testable import JikanAPI

@Test func topMangaDecoding() throws {
    let jsonData = try TestJSONLoader.data(forResource: "top_manga_response")
    let decoder = JSONDecoder()
    decoder.keyDecodingStrategy = .convertFromSnakeCase
    let response = try decoder.decode(TopMangaResponse.self, from: jsonData)
    
    #expect(response.data.count == 2)
    #expect(response.pagination.currentPage == 7828)
    #expect(response.data.first != nil)
    
    if let first = response.data.first {
        #expect(first.malId == 620)
        #expect(first.type == "Manhua")
        #expect(first.published?.prop?.from?.day == 1422)
    }
}

@Test func topAnimeDecoding() throws {
    let jsonData = try TestJSONLoader.data(forResource: "top_anime_response")
    let decoder = JSONDecoder()
    decoder.keyDecodingStrategy = .convertFromSnakeCase
    let response = try decoder.decode(TopAnimeResponse.self, from: jsonData)
    
    #expect(response.data.count == 1)
    #expect(response.pagination.items.total == 1)
    
    guard let anime = response.data.first else {
        Issue.record("Expected at least one anime entry in fixture.")
        return
    }
    
    #expect(anime.malId == 1)
    #expect(anime.title == "Cowboy Bebop")
    #expect(anime.broadcast?.string == "Fridays at 01:00 (JST)")
}
