//
//  QuoteRepository.swift
//  Sylando
//
//  Created by Denys Ilchenko on 30.04.25.
//

import Foundation

class QuoteRepository {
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
