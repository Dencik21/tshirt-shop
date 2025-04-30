//
//  CartViewModel.swift
//  Sylando
//
//  Created by Denys Ilchenko on 29.04.25.
//

import Foundation
 
@MainActor

class CartViewModel: ObservableObject {
    
    @Published var cartShirt: [Shirt] = [
        Shirt(title: "Classic T-shirt", price: 19.99, size:.m),
        Shirt(title: "Black T-shirt", price: 24.99, size: .l),
        Shirt(title: "Graphic T-shirt", price: 30.50, size: .s)
    ]
    var totalPrice: Double {
        cartShirt.reduce(0) { $0 + $1.price }
    }
    func addToCart(_ shirt: Shirt) {
        cartShirt.append(shirt)
    }
    func removeFromCart(_ shirt: Shirt){
        if let index = cartShirt.firstIndex(where: { $0.id == shirt.id}){
            cartShirt.remove(at: index)
        }
    }
    func clearCart(){
        cartShirt.removeAll()
    }
}
