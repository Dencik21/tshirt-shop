//
//  ShirtListView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import SwiftUI

struct ShirtListView: View {
    
    @StateObject private var shirtsViewModel = ShirtsViewModel()
    
    var body: some View {
        List(shirtsViewModel.shirts) { shirt in
           VStack(alignment: .leading) {
            Image(systemName: "photo")
                    .resizable()
                    .frame(width: 50, height: 50)
                 Text(shirt.title)
                   .font(.headline)
                 Text(shirt.size)
                   .font(.caption)
                 Text(shirt.price.description)
                  .font(.caption)
            }
        }
        .navigationTitle("T-Shirts")
    }
        
}

#Preview {
    NavigationStack {
        ShirtListView()
    }
   
}
