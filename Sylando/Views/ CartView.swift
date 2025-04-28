//
//   CartView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import SwiftUI

struct CartView: View {
    @StateObject private var userViewModel = UserViewModel()
    var body: some View {
        NavigationStack {
            List {
            NavigationLink("Go to User Info", destination:UserInfoView().environmentObject(userViewModel))
            }
            .navigationTitle("Cart")
        }
          
    }
     
}

#Preview {
    CartView()
}
