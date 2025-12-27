//
//  HomeViewController.swift
//  ChainTech_Task
//
//  Created by Mac on 26/12/25.
//

import UIKit
import LocalAuthentication

class HomeViewController: UIViewController {
    
    @IBOutlet weak var passwordTableView: UITableView!
    @IBOutlet weak var addBtn: UIButton!
    
    let viewModel = HomeViewModel()
    
    var addView: AddView?
    var selectedIndex : Int?
    let sheetHeight: CGFloat = 340
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        registerTable()
        registerCell()
        loadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        loadData()
    }
    
    func setupUI(){
        title = "Password Manager"
        addBtn.layer.cornerRadius = 10
    }
    
    func registerTable(){
        passwordTableView.dataSource = self
        passwordTableView.delegate = self
    }
    
    func registerCell(){
        let uiNib = UINib(nibName: "HomeTableViewCell", bundle: nil)
        passwordTableView.register(uiNib, forCellReuseIdentifier: "HomeTableViewCell")
    }
    
    func loadData(){
        viewModel.fetchAcc()
        passwordTableView.reloadData()
    }
    @IBAction func btnAdd(_ sender: UIButton) {
        selectedIndex = nil
        showAddView(isEdit: false)
    }
    
    func showAddView(isEdit: Bool) {
        guard let view = Bundle.main.loadNibNamed("AddView",owner: self)?.first as? AddView else { return }
        
        view.frame = self.view.bounds
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        if isEdit, let index = selectedIndex {
            let acc = viewModel.accountDetails[index]
            let model = AccountModel(
                title: acc.title ?? "",
                userName: acc.userName ?? "",
                password: acc.password ?? ""
            )
            view.configureForEdit(model: model)
        } else {
            view.configureForAdd()
        }
        
        view.onAdd = { [weak self] model in
            CoreDataManager.shared.saveDetails(mdl: model)
            self?.loadData()
            self?.hideAddView()
        }
        
        view.onUpdate = { [weak self] model in
            guard let index = self?.selectedIndex, index < (self?.viewModel.accountDetails.count)! else { return }
            self?.viewModel.updateAcc(at: index, model: model)
            self?.loadData()
            self?.hideAddView()
        }
        
        view.onDelete = { [weak self] in
            guard let index = self?.selectedIndex else { return }
            self?.viewModel.deleteAcc(at: index)
            self?.loadData()
            self?.hideAddView()
        }
        
        view.onDismiss = { [weak self] in
            self?.hideAddView()
        }
        
        view.bottomConstraint.constant = -sheetHeight
        
        self.view.addSubview(view)
        addView = view
        view.show()
    }
    
    func hideAddView() {
        guard let view = addView else { return }
        
        view.hide { [weak self] in
            view.removeFromSuperview()
            self?.addView = nil
        }
    }
}

extension HomeViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.accountDetails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = passwordTableView.dequeueReusableCell(withIdentifier: "HomeTableViewCell", for: indexPath) as! HomeTableViewCell
        
        let data = viewModel.accountDetails[indexPath.row]
        cell.titleLbl.text = data.title
        cell.pwdLbl.text = data.password
        cell.setPwd(pass: data.password ?? "")
        
        return cell
    }
}

extension HomeViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        selectedIndex = indexPath.row
        showAddView(isEdit: true)
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }
}
