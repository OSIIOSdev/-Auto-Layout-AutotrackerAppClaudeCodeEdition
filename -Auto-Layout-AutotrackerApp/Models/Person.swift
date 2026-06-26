//
//  Person.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 24.02.2026.
//

struct Person {
    let name: String
    let surname: String
    let email: String
    let phone: String
    
    static func getPerson() -> Person {
        let sharedData = DataStore.shared
        
        return Person(name: sharedData.names[0],
                      surname: sharedData.surnames[0],
                      email: sharedData.emails[0],
                      phone: sharedData.phones[0]
        )
    }
}
