//
//  UserInfoView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import SwiftUI

struct UserInfoView: View {
    @StateObject private var userInfoViewModel = UserViewModel()
    var body: some View {
         Form {
            Section(header: Text("User info")) {
                TextField("Name", text: $userInfoViewModel.name)
                    .autocapitalization(.words)
                TextField("Street", text: $userInfoViewModel.street)
                    .textContentType(.streetAddressLine1)
                    .autocapitalization(.words)
                TextField("City", text: $userInfoViewModel.city)
                    .textContentType(.addressCity)
                    .autocapitalization(.words)
            }
             Section(header: Text("Gespeicherte User")){
                 if userInfoViewModel.user.isEmpty {
                    ContentUnavailableView{
                        Label("Noch kein Daten vorhanden", systemImage:"person.fill.questionmark")
                     } description: {
                         Text("Du kannst deine Daten hier speichern")
                     }
                 }
                 List(userInfoViewModel.user) { user in
                     Text("Ihre Name: \(user.name)")
                     Text("Street: \(user.street)")
                     Text("City: \(user.city)")
                 }
             }
        }
        Button{
            userInfoViewModel.userspeichern()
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
    }
   
}
