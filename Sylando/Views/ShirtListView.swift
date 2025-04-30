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
            ShirtListRowView(shirtsViewModel: shirtsViewModel, shirt: shirt)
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
        .scrollContentBackground(.hidden)
        .toolbar{
            ToolbarItem(placement: .topBarTrailing){
                Button{
                    showAddSheet.toggle()
                } label: {
                    ZStack{
                        Image(systemName: "tshirt.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.orange)
                        Image(systemName: "plus.bubble.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                            .foregroundColor(.brown)
                        
                    }
                    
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
