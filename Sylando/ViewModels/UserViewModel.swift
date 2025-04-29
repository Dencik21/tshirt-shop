//
//  UserViewModel.swift
//  Sylando
//
//  Created by Denys Ilchenko on 28.04.25.
//

import Foundation

@MainActor

class UserViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var street: String = ""
    @Published var city: String = ""
    @Published var  showerror: Bool = false
    @Published var errorMessage: String = ""
    @Published var user: [User] = []
    
    func userspeichern() {
        guard !name.isEmpty && !street.isEmpty && !city.isEmpty else {
        errorMessage = "Please fill all fields"
            showerror = true
            return }
        let newUser = User(name: name, city: city, street: street)
        user.append(newUser)
        print("Gespeicherter Benutzer: \(newUser)")
        name = ""
        street = ""
        city = ""
    }
}
