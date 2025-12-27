//
//  AddView.swift
//  ChainTech_Task
//
//  Created by Mac on 26/12/25.
//

import UIKit

final class AddView: UIView {

    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var userNameTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var addButton: UIButton!
    @IBOutlet weak var deleteButton: UIButton!
    
    var onAdd: ((AccountModel) -> Void)?
    var onUpdate: ((AccountModel) -> Void)?
    var onDelete: (() -> Void)?
    var onDismiss: (() -> Void)?
    
    private var isEditMode = false
    private var isPasswordVisible = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
        setupDismissGesture()
        setupPasswordEye()
    }
    
    private func setupUI() {
        containerView.layer.cornerRadius = 16
        addButton.layer.cornerRadius = 12
        deleteButton.layer.cornerRadius = 12
        deleteButton.backgroundColor = .systemRed
    }
    
    func setupPasswordEye() {
        let eyeButton = UIButton(type: .system)
        eyeButton.setImage(UIImage(systemName: "eye.slash"), for: .normal)
        eyeButton.tintColor = .gray
        eyeButton.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        eyeButton.addTarget(self, action: #selector(togglePassword), for: .touchUpInside)
        
        passwordTextField.isSecureTextEntry = true
        passwordTextField.rightView = eyeButton
        passwordTextField.rightViewMode = .always
    }
    
    @objc func togglePassword(_ sender: UIButton) {
        isPasswordVisible.toggle()
        
        let text = passwordTextField.text
        passwordTextField.text = ""
        passwordTextField.isSecureTextEntry = !isPasswordVisible
        passwordTextField.text = text
        
        let img = isPasswordVisible ? "eye" : "eye.slash"
        sender.setImage(UIImage(systemName: img), for: .normal)
    }
    
    func configureForAdd() {
        isEditMode = false
        deleteButton.isHidden = true
        addButton.setTitle("Add Account", for: .normal)
        clearFields()
    }
    
    func configureForEdit(model: AccountModel) {
        isEditMode = true
        deleteButton.isHidden = false
        addButton.setTitle("Update", for: .normal)
        
        titleTextField.text = model.title
        userNameTextField.text = model.userName
        passwordTextField.text = model.password
    }
    
    @IBAction func addButtonTapped(_ sender: UIButton) {
        let model = AccountModel(
            title: titleTextField.text ?? "",
            userName: userNameTextField.text ?? "",
            password: passwordTextField.text ?? ""
        )
        
        if isEditMode {
            onUpdate?(model)
        } else {
            onAdd?(model)
        }
    }
    
    @IBAction func deleteButtonTapped(_ sender: UIButton) {
        onDelete?()
    }
    
    func show() {
        bottomConstraint.constant = 0
        UIView.animate(withDuration: 0.3) {
            self.layoutIfNeeded()
        }
    }
    
    func hide(completion: (() -> Void)? = nil) {
        bottomConstraint.constant = -340
        UIView.animate(withDuration: 0.3, animations: {
            self.layoutIfNeeded()
            self.backgroundColor = .clear
        }) { _ in
            completion?()
        }
    }
    
    func clearFields() {
        titleTextField.text = ""
        userNameTextField.text = ""
        passwordTextField.text = ""
        isPasswordVisible = false
        passwordTextField.isSecureTextEntry = true
    }
}

extension AddView {
    func setupDismissGesture() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(bgTapped(_:)))
        tap.cancelsTouchesInView = false
        addGestureRecognizer(tap)
    }
    
    @objc func bgTapped(_ gesture: UITapGestureRecognizer) {
        let point = gesture.location(in: self)
        if containerView.frame.contains(point) { return }
        onDismiss?()
    }
}
