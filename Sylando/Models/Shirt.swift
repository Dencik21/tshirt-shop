//
//  Shirt.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import Foundation

struct Shirt: Identifiable {
    var id: UUID = UUID()
    var title: String
    var price: Double
    var size: Size = .m
    var quote: Quote?
}
