//
//  ShirtListRowView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 30.04.25.
//

import SwiftUI

struct ShirtListRowView: View {
    @ObservedObject var shirtsViewModel: ShirtsViewModel
    let shirt: Shirt
    var body: some View {
        HStack(spacing: 15){
            Image(systemName: "tshirt.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
                .foregroundColor(.cyan)
                .padding(10)
                .background(Color.gray.opacity(0.1))
                .clipShape(Circle())
            
             VStack(alignment: .leading, spacing: 5){
                 Text(shirt.title)
                     .font(.headline)
                     .foregroundColor(.primary)
                 
                 Text("Größe: \(shirt.size)")
                     .font(.subheadline)
                     .foregroundColor(.secondary)
                 
                 Text("Preis: \(shirt.price, specifier: "%.2f") €")
                     .font(.caption)
                     .foregroundColor(.secondary)
                 
                  if let quote = shirt.quote {
                      Text(quote.text)
                          .font(.caption)
                          .foregroundColor(.gray)
                          .italic()
                          .lineLimit(2)
                 }
            }
              Spacer()
                
            }
          .padding(.vertical, 5)
          .frame(height: 100)
          .frame(maxWidth: 500)
          .background(Color.accentColor.opacity(0.1))
          .cornerRadius(20)
        }
    }


#Preview {
    ShirtListRowView(
        shirtsViewModel: ShirtsViewModel(), shirt: Shirt(title: "Classic T-shirt", price: 20.00, size: .m, quote:Quote(id: "1", text: "Stay focused on your goals.", author: "Unknown",  category: "Motivation"))
        )
}
