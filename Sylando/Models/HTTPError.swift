//
//  HTTPError.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//


enum HTTPError: Error {
    case invalidURL, fetchFailed
    
    var message: String {
        switch self {
        case .invalidURL: "Die URL ist ungültig"
        case .fetchFailed: "Laden ist fehlgeschlagen"
        }
    }
}
