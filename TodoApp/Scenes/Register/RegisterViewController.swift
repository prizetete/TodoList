//
//  RegisterViewController.swift
//  TodoApp
//

import UIKit

protocol RegisterDisplayLogic: AnyObject {
    func displayRegisterSuccess()
    func displayRegisterError(viewModel: Register.DoRegister.ViewModel)
}

class RegisterViewController: UIViewController {
    // MARK: - IBOutlets

    @IBOutlet var emailTextField: UITextField! {
        didSet { emailTextField.textContentType = .emailAddress }
    }
    @IBOutlet var passwordTextField: UITextField! {
        didSet { passwordTextField.isSecureTextEntry = true }
    }
    @IBOutlet var nameTextField: UITextField!
    @IBOutlet var ageTextField: UITextField! {
        didSet { ageTextField.keyboardType = .numberPad }
    }
    @IBOutlet var registerBtn: UIButton! {
        didSet {
            registerBtn.layer.cornerRadius = 8.0
            registerBtn.addTarget(self, action: #selector(register), for: .touchUpInside)
        }
    }

    // MARK: - VIP

    var interactor: RegisterBusinessLogic?
    var router: RegisterRoutingLogic?

    func setup() {
        let interactor = RegisterInteractor()
        let presenter = RegisterPresenter()
        let router = RegisterRouter()
        interactor.presenter = presenter
        presenter.viewController = self
        router.viewController = self
        self.interactor = interactor
        self.router = router
    }

    // MARK: - View Life Cycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        setupView()
    }

    // MARK: - UI Setup

    private func setupView() {
        navigationItem.title = "Register"
        view.backgroundColor = .orange
        navigationController?.navigationBar.barTintColor = .orange
        navigationController?.navigationBar.isTranslucent = false
    }

    // MARK: - Actions

    @objc private func register() {
        registerBtn.isUserInteractionEnabled = false

        guard let email = emailTextField.text, email != "", email.isValidEmail() else {
            emailTextField.becomeFirstResponder()
            showAlert(message: "กรอก email ใหม่") { self.registerBtn.isUserInteractionEnabled = true }
            return
        }
        guard let password = passwordTextField.text, password != "", password.isValidPassword() else {
            passwordTextField.becomeFirstResponder()
            showAlert(message: "กรอก password ใหม่") { self.registerBtn.isUserInteractionEnabled = true }
            return
        }
        guard let name = nameTextField.text, name != "", name.isValidName() else {
            nameTextField.becomeFirstResponder()
            showAlert(message: "กรอก name ใหม่") { self.registerBtn.isUserInteractionEnabled = true }
            return
        }
        guard let age = ageTextField.text, age != "", age.isValidAge() else {
            ageTextField.becomeFirstResponder()
            showAlert(message: "กรอก age ใหม่") { self.registerBtn.isUserInteractionEnabled = true }
            return
        }

        interactor?.doRegister(request: Register.DoRegister.Request(
            email: email, password: password, name: name, age: Int(age) ?? 0
        ))
    }

    private func showAlert(message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in completion?() })
        present(alert, animated: true)
    }
}

// MARK: - RegisterDisplayLogic

extension RegisterViewController: RegisterDisplayLogic {
    func displayRegisterSuccess() {
        registerBtn.isUserInteractionEnabled = true
        showAlert(message: "Register Success") { self.router?.routeBack() }
    }

    func displayRegisterError(viewModel: Register.DoRegister.ViewModel) {
        registerBtn.isUserInteractionEnabled = true
        showAlert(message: viewModel.errorMessage ?? "")
    }
}
