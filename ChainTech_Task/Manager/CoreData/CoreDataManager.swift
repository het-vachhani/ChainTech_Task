//
//  CoreDataManager.swift
//  ChainTech_Task
//
//  Created by Mac on 26/12/25.
//

import Foundation
import CoreData
import UIKit

final class CoreDataManager{
    static let shared = CoreDataManager()
    private init() {}
    
    var context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    func saveContext(){
        if context.hasChanges{
            do{
                try context.save()
            }catch{
                print("Error", error)
            }
        }
    }
    
    func saveDetails(mdl : AccountModel){
        let account = Accounts(context: context)
        account.title = mdl.title
        account.userName = mdl.userName
        account.password = mdl.password
        
        saveContext()
    }
    
    func fetchDetails() -> [Accounts] {
        let request: NSFetchRequest<Accounts> = Accounts.fetchRequest()
        
        do {
            return try context.fetch(request)
        } catch {
            print("Fetch Error:", error)
            return []
        }
    }
    
    func updateDetails(account : Accounts, mdl : AccountModel){
        account.title = mdl.title
        account.userName = mdl.userName
        account.password = mdl.password
        
        saveContext()
    }
    
    func deleteDetails(account : Accounts){
        context.delete(account)
        saveContext()
    }
}
