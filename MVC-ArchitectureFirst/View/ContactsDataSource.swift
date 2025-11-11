//
//  ContactsDataSource.swift
//  MVC-ArchitectureFirst
//
//  Created by OM BHAGWAN on 11/11/25.
//

import Foundation
import UIKit

final class ContactsDataSource: NSObject, UITableViewDataSource, UITableViewDelegate {
    
    private var contacts: [Contact] = []
    var didSelectContact: ((Contact) -> Void)?

    func update(with contacts: [Contact]) {
        self.contacts = contacts
    }

    // MARK: UITableViewDataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return contacts.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 69
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let contact = contacts[indexPath.row]
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ContactCell", for: indexPath) as? ContactCell else {
            return UITableViewCell()
        }
        cell.configure(with: contact)
        return cell
    }

    // MARK: UITableViewDelegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let contact = contacts[indexPath.row]
        didSelectContact?(contact)
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
