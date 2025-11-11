//
//  ViewController.swift
//  MVC-ArchitectureFirst
//
//  Created by OM BHAGWAN on 11/11/25.
//

import UIKit

class ViewController: UIViewController {
    

    @IBOutlet weak var tableView: UITableView!
    
    private let dataSource = ContactsDataSource()
    
    private let service: ContactsServiceProtocol = ContactsService()
   
    private var contacts: [Contact] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
      
        title = "Contacts"
        view.backgroundColor = .systemBackground
        setupTableView()
        fetchContacts()
    }
    
    private func setupTableView() {
        tableView.dataSource = dataSource
        tableView.delegate = dataSource
        dataSource.didSelectContact = { [weak self] contact in
            self?.showDetail(for: contact)
        }
    }
    
    private func fetchContacts() {
        service.fetchContacts { [weak self] result in
            DispatchQueue.main.async { [weak self] in
                guard let self = self else { return }
                switch result {
                case .success(let contacts):
                    self.contacts = contacts
                    self.dataSource.update(with: contacts)
                    self.tableView.reloadData()
                case .failure(let error):
                    // handle error (show alert)
                    self.showError(error)
                }
            }
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let contact = sender as? Contact else { return }
        if segue.identifier == "showDetail" {
            let vc = segue.destination as! ContactDetailVC
            vc.contact = contact
        }
    }
    
    private func showDetail(for contact: Contact) {
        performSegue(withIdentifier: "showDetail", sender: contact)
       // let vc = ContactDetailViewController(contact: contact)
      //  navigationController?.pushViewController(vc, animated: true)
    }
    
    private func showError(_ error: Error) {
        let alert = UIAlertController(title: "Error", message: error.localizedDescription, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }


}
