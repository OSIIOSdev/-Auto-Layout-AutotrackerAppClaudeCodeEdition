//
//  Untitled.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 21.07.2025.
//

struct User {
    let person: Person
    let username: String
    let password: String
}

struct Person {
    let firstName: String
    let lastName: String
    let email: String
    let phoneNumber: String
}

let user1 = User(person: person1, username: "theCoursive", password: "!15A081991bc")
let person1 = Person(firstName: "OSI", lastName: "IOSdev", email: "OSIIOSdev@gmail.com", phoneNumber: "9771680482")

let user2 = User(person: person2, username: "bru", password: "123456")
let person2 = Person(firstName: "bru", lastName: "bru", email: "bru@gnail.com", phoneNumber: "9255201460")
