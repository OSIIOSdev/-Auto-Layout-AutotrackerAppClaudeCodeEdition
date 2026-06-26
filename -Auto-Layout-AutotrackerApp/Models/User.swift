//
//  Untitled.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 21.07.2025.
//

struct User {
    let person: Person
    let login: String
    let password: String
    
    static func getUser() -> User {
        let sharedData = DataStore.shared
        
        return User(person: Person.getPerson(),
                    login: sharedData.logins[0],
                    password: sharedData.passwords[0]
        )
    }
}
