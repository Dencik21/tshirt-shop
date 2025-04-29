//
//  UserInfoView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import SwiftUI

struct UserInfoView: View {
    @EnvironmentObject var userViewModel: UserViewModel
    
    var body: some View {
         Form {
            Section(header: Text("User info")) {
                TextField("Name", text: $userViewModel.name)
                    .autocapitalization(.words)
                TextField("Street", text: $userViewModel.street)
                    .textContentType(.streetAddressLine1)
                    .autocapitalization(.words)
                TextField("City", text: $userViewModel.city)
                    .textContentType(.addressCity)
                    .autocapitalization(.words)
            }
             Section(header: Text("Gespeicherte User")){
                 if userViewModel.user.isEmpty {
                    ContentUnavailableView{
                        Label("Noch kein Daten vorhanden", systemImage:"person.fill.questionmark")
                     } description: {
                         Text("Du kannst deine Daten hier speichern")
                     }
                 }
                 List(userViewModel.user) { user in
                     Text("Ihre Name: \(user.name)")
                     Text("Street: \(user.street)")
                     Text("City: \(user.city)")
                 }
             }
        }
        Button{
            userViewModel.userspeichern()
        } label: {
           Text("Save")
                .font(.title)
                .foregroundColor(.white)
                .padding()
                .background(Color.orange)
                .cornerRadius(20)
       }
          
         .navigationTitle("User info")
    }
}

#Preview {
    NavigationStack {
        UserInfoView()
            .environmentObject(UserViewModel())
    }
   
}
