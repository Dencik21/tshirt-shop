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
    @State var navigationToSummary: Bool = false
    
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
                                VStack(alignment: .leading){
                                Text(shirt.title)
                                        .font(.title3)
                                Text("Größe: \(shirt.size)")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Text("Preis: \(shirt.price, specifier: "%.2f") €")
                                    .font(.subheadline)
                                
                            }
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive){
                                    cartViewModel.removeFromCart(shirt)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    }
                }
                Button {
                    navigationToSummary = true
                } label: {
                    HStack{
                        Text("Zur Kasse gehen")
                        Image(systemName: "basket.fill")
                    }
                        .font(.title2)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 400, height: 50)
                        .background(cartViewModel.cartShirt.isEmpty ? Color.gray : Color.orange)
                        .cornerRadius(20)
                        .shadow(radius: 5)
                       
                }
                .disabled(cartViewModel.cartShirt.isEmpty)
                .listRowBackground(Color.clear)
            }
            
            .navigationTitle("Warenkorb")
            .navigationDestination(isPresented: $navigationToSummary){
                CheckoutSummaryView()
                    .environmentObject(userViewModel)
                    .environmentObject(cartViewModel)
            }
            
        }
        
    }
    
}

#Preview {
    CartView().environmentObject(UserViewModel()).environmentObject(CartViewModel())
}
