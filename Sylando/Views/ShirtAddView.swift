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
                
                if shirtsViewModel.userAddedSchirts.isEmpty {
                    ContentUnavailableView{
                        Label("Noch keine T-Shirts", systemImage:"tshirt.fill")
                    } description: {
                        Text("Du kannst in diesem Abschnitt neue T-Shirts hinzufügen. Führ einfach alle notwendigen Details ein und drücke Plus unten an.")
                    }
                } else {
                    List {
                        ForEach(shirtsViewModel.userAddedSchirts) { shirt in
                                VStack(alignment: .leading){
                                        Text(shirt.title)
                                            .font(.headline)
                                        Text("Preis: \(shirt.price, specifier: "%.2f") €")
                                            .font(.caption)
                                        Text("Größe: \(shirt.size.title)")
                                            .font(.caption)
                                    }
                            }
                    }
                }
                
            }
            .navigationTitle("Neues T-Shirt")
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    Button {
                        shirtsViewModel.addShirt()
                    } label: {
                        Image(systemName: "plus")
                            .foregroundColor(.white)
                            .padding()
                            .frame(width: 50, height: 50)
                            .background(Color.orange)
                            .clipShape(Circle())
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button{
                        isPresented = false
                    } label: {
                        Image(systemName: "xmark.circle")
                    }
                    
                }
            }
        }
    }
}
#Preview {
    ShirtAddView(isPresented: .constant(false)).environmentObject(ShirtsViewModel())
        .environmentObject(CartViewModel())
}
