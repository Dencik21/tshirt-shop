//
//  CheckoutSummaryView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 29.04.25.
//

import SwiftUI

struct CheckoutSummaryView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    @EnvironmentObject var userViewModel: UserViewModel
    var body: some View {
       Form {
           Section(header: Text("Persönliche Angaben")){
               if userViewModel.user.isEmpty {
                   ContentUnavailableView{
                       Label("Keiene Benutzerdaten", systemImage: "person.circle.fill")
                   } description: {
                       Text("Bitte füge deine persönlichen Daten hinzu.")
                   }
               } else {
                   let lastUser = userViewModel.user.last!
                   VStack(alignment: .leading) {
                       Text("Name: \(lastUser.name)")
                       Text("Straße: \(lastUser.street)")
                       Text("Stadt: \(lastUser.city)")
                   }
               }
           }
           Section(header: Text("Bestellzusammenfassung")){
               if cartViewModel.cartShirt.isEmpty {
                   ContentUnavailableView{
                       Label("Warenkorb ist leer", systemImage: "cart.fill.badge.questionmark")
                   } description: {
                       Text("Dein Warenkorb enthält keine Produkte.")
                   }
               } else {
                   ForEach(cartViewModel.cartShirt){ shirt in
                       HStack{
                           Text(shirt.title)
                               .font(.title3)
                               Spacer()
                        Text("\(shirt.price, specifier: "%.2f") €")
                               .font(.subheadline)
                           Text("Größe: \(shirt.size.title)")
                               .font(.subheadline)
                       }
                     }
                   }
               }
              Section(header: Text("Kostenübersicht")){
               Text("Gesamt: \(cartViewModel.totalPrice, specifier: "%.2f") €")
                      .font(.headline)
           }
           }
           .navigationTitle("Bestellübersicht")
          
        }
       
    }


#Preview {
    NavigationStack {
        CheckoutSummaryView()
            .environmentObject(UserViewModel())
            .environmentObject(CartViewModel())
    }
    
}
