//
//  UserInfoView.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import SwiftUI

struct UserInfoView: View {
    @EnvironmentObject var userViewModel: UserViewModel
    @Environment(\.dismiss) var dismiss
    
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
             Button{
                 userViewModel.userspeichern()
                 if !userViewModel.user.isEmpty {
                     dismiss()
                 }
             } label: {
                 HStack{
                    Text("Deine Daten speichern")
                    Image(systemName: "person.crop.circle.badge.plus")
                 }
               
                     .font(.title3)
                     .foregroundColor(.white)
                     .padding()
                     .frame(width: 400, height: 50)
                     .background(Color.orange)
                     .cornerRadius(50)
            }
             .listRowBackground(Color.clear)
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
