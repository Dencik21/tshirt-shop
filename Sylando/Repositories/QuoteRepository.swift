//
//  QuoteRepository.swift
//  Sylando
//
//  Created by Denys Ilchenko on 30.04.25.
//

import Foundation

protocol QuoteRepository {
    func  getQuteFromAPI() async throws -> [Quote]
}


class RemoteQuoteRepository: QuoteRepository {
    func getQuteFromAPI() async throws -> [Quote] {
        let urlString = "https://api.syntax-institut.de/quotes?language=DE"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode([Quote].self, from: data)
        
        return result
    }
}
class LocalQuoteRepository: QuoteRepository {
    private let dummyQuotes: [Quote] = [
        Quote(id: "1", text: "Bleib positiv", author: "Unknown", category: "Motivation"),
        Quote(id: "2", text: "Sei geduldig", author: "Unknown", category: "Motivation"),
        Quote(id: "3", text: "Das Leben ist ein Abenteuer", author: "Unknown", category: "Motivation"),
        Quote(id: "4", text: "Träum groß, arbeite hart", author: "Unknown", category: "Motivation")

    ]
    func getQuteFromAPI() async throws -> [Quote] {
        try await Task.sleep(nanoseconds: 500_000_000)
        return dummyQuotes
    }
}
