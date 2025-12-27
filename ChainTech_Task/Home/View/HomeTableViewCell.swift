//
//  HomeTableViewCell.swift
//  ChainTech_Task
//
//  Created by Mac on 26/12/25.
//

import UIKit

class HomeTableViewCell: UITableViewCell {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var pwdLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        titleLbl.text = nil
        pwdLbl.text = nil
    }
    
    func setPwd(pass : String){
        if pass.isEmpty{
            pwdLbl.text = ""
            return
        }
        
        let dotCount = max(pass.count, 6)
        pwdLbl.text = String(repeating: "*", count: dotCount)
    }
}
