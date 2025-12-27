//
//  HomeViewModel.swift
//  ChainTech_Task
//
//  Created by Mac on 26/12/25.
//

import Foundation
import CoreData

final class HomeViewModel{
    
    var accountDetails : [Accounts] = []
    
    func fetchAcc(){
        accountDetails = CoreDataManager.shared.fetchDetails()
    }
    
    func updateAcc(at index: Int, model: AccountModel) {
        let acc = accountDetails[index]
        CoreDataManager.shared.updateDetails(account: acc, mdl: model)
    }
    
    func deleteAcc(at index: Int) {
        let acc = accountDetails[index]
        CoreDataManager.shared.deleteDetails(account: acc)
        accountDetails.remove(at: index)
    }
}
