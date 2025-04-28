//
//  ShirtsViewModel.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import Foundation
 
@MainActor
class ShirtsViewModel: ObservableObject {
    
    @Published var shirts: [Shirt] = [
        Shirt(title: "Classic T-shirt", price: 19.99, size: "M"),
        Shirt(title: "Black T-shirt", price: 24.99, size: "L"),
        Shirt(title: "Graphic T-shirt", price: 30.50, size: "S")
    ]
}
