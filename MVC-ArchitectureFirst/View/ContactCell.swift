//
//  ContactCell.swift
//  MVC-ArchitectureFirst
//
//  Created by OM BHAGWAN on 11/11/25.
//

import UIKit

class ContactCell: UITableViewCell {

    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var emailLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(with contact: Contact) {
        nameLbl.text = contact.name
        emailLbl.text = contact.email ?? "No email"
    }

}
