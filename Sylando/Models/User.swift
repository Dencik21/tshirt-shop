//
//  User.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import Foundation
 
struct User: Identifiable {
    var id: UUID = UUID()
    var name: String
    var city: String
    var street: String
 
}
