//
//  ContactsService.swift
//  MVC-ArchitectureFirst
//
//  Created by OM BHAGWAN on 11/11/25.
//

import Foundation

import Foundation

protocol ContactsServiceProtocol {
    func fetchContacts(completion: @escaping (Result<[Contact], Error>) -> Void)
}

final class ContactsService: ContactsServiceProtocol {
    // In a real app you'd do a network request or database fetch.
    func fetchContacts(completion: @escaping (Result<[Contact], Error>) -> Void) {
        // Simulate async fetch
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.4) {
            let contacts = [
                Contact(id: UUID(), name: "Asha Patel", email: "asha@example.com"),
                Contact(id: UUID(), name: "Ravi Kumar", email: "ravi@example.com"),
                Contact(id: UUID(), name: "Maya Singh", email: "maya@example.com")
            ]
            completion(.success(contacts))
        }
    }
}
