//
//  PurchaseConfirmationView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 30.04.25.
//

import SwiftUI

struct PurchaseConfirmationView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 20){
            Image(systemName: "checkmark.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundColor(.green)
            Text("Bestellung erfolgreich")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Vielen Dank für Ihre Bestellung! Deine Bestellung wird in Kürze bearbeitet.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
             
            Button{
                dismiss()
            }label:{
                Text("Zurück zum Shop")
                    .font(.title3)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(20)
                    .shadow(radius: 5)
            }
            .padding(.horizontal)
            .navigationTitle("Bestellungbestätigung")
            .navigationBarBackButtonHidden(true) // verschachteln wir Buttom zurück
            
        }
    }
}

#Preview {
    PurchaseConfirmationView()
}
