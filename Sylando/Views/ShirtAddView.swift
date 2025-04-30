//
//  ShirtAddView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 29.04.25.
//

import SwiftUI

struct ShirtAddView: View {
    @EnvironmentObject  var shirtsViewModel: ShirtsViewModel
    @Binding var isPresented: Bool
    @EnvironmentObject var cartViewModel: CartViewModel
    
    var body: some View {
        NavigationStack{
            Form {
                Section(header: Text("Details")) {
                    TextField("T-Shirt", text: $shirtsViewModel.title)
                    TextField("Preis", value: $shirtsViewModel.price, format:.number)
                        .keyboardType(.decimalPad)
                    Picker("Größe", selection: $shirtsViewModel.size) {
                        ForEach(Size.allCases, id: \.self) { size in
                            Text(size.title)
                        }
                    }
                }
                Section(header: Text("Preview")) {
                    if !shirtsViewModel.quotes.isEmpty, let quotes = shirtsViewModel.quotes.first {
                        ZStack {
                            Image(systemName: "tshirt.fill")
                                .font(.system(size: 200))
                                .fontWeight(.ultraLight)
                                .foregroundStyle(.blue)
                            
                            Text(quotes.text)
                                .font(.caption)
                                .fontWeight(.bold)
                                .frame(width: 110)
                                .foregroundStyle(.white)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                    }  else {
                        ContentUnavailableView{
                            Label("Noch keine Zitate auf deinem T-Shirt", systemImage:"quote.closing")
                         } description: {
                             Text("Klike auf New Zitate, um neue Zitate zu laden.")
                         }
                    }
                }
                Section{
                    Button{
                        shirtsViewModel.fetchQuotes()
                    } label: {
                        Text("Neue Zitate laden")
                            .font(.title3)
                            .foregroundColor(.white)
                            .padding()
                            .frame(width: 400, height: 50)
                            .background(Color.orange)
                            .cornerRadius(50)
                    }
                    .listRowBackground(Color.clear)
                    
                }
                
                Button {
                    shirtsViewModel.addShirt()
                    isPresented = false
                } label: {
                    HStack{
                        Text("Neues T-Shirt")
                            .font(.headline)
                            .foregroundColor(.white)
                       
                            Image(systemName: "tshirt")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 40)
                                    .foregroundColor(.white)
                    }
                }
                .listRowBackground(Color.clear)
                .frame(width: 400, height: 50)
                .background(Color.orange)
                .accessibilityLabel("Add new T-Shirt")
                .disabled(shirtsViewModel.title.isEmpty || shirtsViewModel.price.isNaN)
                
                
            }
            
        }
        .navigationTitle("Neues T-Shirt")
        .toolbar {
            ToolbarItem(placement: .bottomBar) {
                
            }
        }
    }
}

#Preview {
    ShirtAddView(isPresented: .constant(false)).environmentObject(ShirtsViewModel())
        .environmentObject(CartViewModel())
}
