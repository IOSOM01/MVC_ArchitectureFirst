//
//  Contact.swift
//  MVC-ArchitectureFirst
//
//  Created by OM BHAGWAN on 11/11/25.
//

import Foundation

struct Contact: Codable, Equatable {
    let id: UUID
    let name: String
    let email: String?
}
