//
//  Quote.swift
//  Sylando
//
//  Created by Denys Ilchenko on 30.04.25.
//

import Foundation
 
struct Quote: Codable, Identifiable {
    var id: String
    var text: String
    var author: String
    var category: String
   
}
