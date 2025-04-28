//
//  NavigationView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import SwiftUI

struct NavigationView: View {
    init() {
      UITabBar.appearance().backgroundColor = .black
      UITabBar.appearance().unselectedItemTintColor = .white
  }
    
    var body: some View {
        TabView{
             Tab("T-Shirts",systemImage: "tshirt.fill"){
                 NavigationStack{
                     ShirtListView()
                 }
            }
            Tab("Cart",systemImage: "cart.fill"){
                NavigationStack{
                    CartView()
                }
            }
        }
    }
}

#Preview {
    NavigationView()
}
