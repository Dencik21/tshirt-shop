//
//   CartView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var userViewModel: UserViewModel
    @EnvironmentObject var cartViewModel: CartViewModel
    
    var body: some View {
        NavigationStack {
            Form {
                
                Section(header: Text("Benutzer")) {
                    NavigationLink("Persönliche Info einfügen", destination: UserInfoView())
                    
                }
                
                Section(header: Text("Waren im Warenkorb")) {
                    if cartViewModel.cartShirt.isEmpty {
                        ContentUnavailableView{
                            Label("Du hast noch keine Waren in deinem Warenkorb.", systemImage:"cart.fill.badge.questionmark")
                        } description: {
                            Text("Du kannst T-Shirts in den Warenkorb hinzufügen.")
                        }
                    } else {
                            ForEach(cartViewModel.cartShirt) { shirt in
                                HStack {
                                    Text(shirt.title)
                                        .font(.title3)
                                    Spacer()
                                    Text("Preis: \(shirt.price, specifier: "%.2f") €")
                                        .font(.subheadline)
                                    Button("Remove"){
                                        cartViewModel.removeFromCart(shirt)
                                    }
                                    .font(.caption)
                                    .foregroundColor(.white)
                                    .padding(5)
                                    .background(Color.red)
                                    .cornerRadius(5)
                                }
                            }
                        
                    }
                }
            }
            .navigationTitle("Warenkorb")
        }
        
    }
    
}

#Preview {
    CartView().environmentObject(UserViewModel()).environmentObject(CartViewModel())
}
