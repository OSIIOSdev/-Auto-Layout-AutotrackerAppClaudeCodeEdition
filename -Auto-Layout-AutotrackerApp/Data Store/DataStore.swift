//
//  DataStore.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 17.02.2026.
//

final class DataStore {
    
    // MARK: - Static properties
    
    static let shared = DataStore()
    
    // MARK: - Public properties
    
    var names = ["OSI"]
    var surnames = ["IOSdev"]
    var phones = ["9771680482"]
    var emails = ["OSIIOSdev@gmail.com"]
    var logins = ["1"]
    var passwords = ["1"]
    
    private init() {}
}
