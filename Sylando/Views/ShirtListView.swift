//
//  ShirtListView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import SwiftUI

struct ShirtListView: View {
    @EnvironmentObject var shirtsViewModel: ShirtsViewModel
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var showAddSheet: Bool = false
    var body: some View {
        List(shirtsViewModel.shirts) { shirt in
           VStack(alignment: .leading) {
            Image(systemName: "photo")
                    .resizable()
                    .frame(width: 50, height: 50)
                 Text(shirt.title)
                   .font(.headline)
               Text(shirt.size.title)
                   .font(.caption)
               Text("Preis: \(shirt.price, specifier: "%.2f") €")
                   .font(.caption)
                  .font(.caption)
               
            }
           .swipeActions(edge: .leading) {
               Button(role: .destructive){
                   shirtsViewModel.deleteShirt(_shirt: shirt)
               } label: {
                   Label("Delete", systemImage: "trash")
               }
           }
           .swipeActions(edge: .trailing){
               Button(role: .destructive){
                   cartViewModel.addToCart(shirt)
               } label: {
                   Label("Add to cart", systemImage: "cart.fill")
               }
               .tint(.gray)
           }
        }
        .navigationTitle("T-Shirts")
        .toolbar{
            ToolbarItem(placement: .topBarTrailing){
                Button{
                    showAddSheet.toggle()
                } label: {
                    Image(systemName: "plus")
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 50, height: 50)
                        .background(Color.orange)
                        .clipShape(Circle())
                }
            }
        }
        .sheet(isPresented: $showAddSheet) {
            ShirtAddView(isPresented: $showAddSheet)
        }
    }
        
}

#Preview {
    NavigationStack {
        ShirtListView().environmentObject(ShirtsViewModel()).environmentObject(CartViewModel())
    }
   
}
