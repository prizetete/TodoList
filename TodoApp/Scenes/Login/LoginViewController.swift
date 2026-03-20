//
//  LoginViewController.swift
//  TodoApp
//

import SwiftyUserDefaults
import UIKit

protocol LoginDisplayLogic: AnyObject {
    func displayLoginSuccess()
    func displayLoginError(viewModel: Login.DoLogin.ViewModel)
}

class LoginViewController: UIViewController {
    // MARK: - IBOutlets

    @IBOutlet var userNameTextField: UITextField!
    @IBOutlet var passwordTextField: UITextField! {
        didSet { passwordTextField.isSecureTextEntry = true }
    }
    @IBOutlet var loginBtn: UIButton! {
        didSet {
            loginBtn.layer.cornerRadius = 8.0
            loginBtn.addTarget(self, action: #selector(login), for: .touchUpInside)
        }
    }

    // MARK: - VIP

    var interactor: LoginBusinessLogic?
    var router: (LoginRoutingLogic & LoginDataPassing)?

    func setup() {
        let interactor = LoginInteractor()
        let presenter = LoginPresenter()
        let router = LoginRouter()
        interactor.presenter = presenter
        presenter.viewController = self
        router.viewController = self
        router.dataStore = interactor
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
        navigationItem.title = "Login"
        navigationItem.hidesBackButton = true
        view.backgroundColor = .orange
        navigationController?.navigationBar.barTintColor = .orange
        navigationController?.navigationBar.isTranslucent = false

        let rightBtn = UIBarButtonItem(title: "Register", style: .plain, target: self, action: #selector(register))
        rightBtn.tintColor = .white
        navigationItem.rightBarButtonItem = rightBtn
    }

    // MARK: - Actions

    @objc private func register() {
        router?.routeToRegister()
    }

    @objc private func login() {
        loginBtn.isUserInteractionEnabled = false

        guard let email = userNameTextField.text, email != "", email.isValidEmail() else {
            userNameTextField.becomeFirstResponder()
            showAlert(message: "กรอก email ใหม่") { self.loginBtn.isUserInteractionEnabled = true }
            return
        }
        guard let password = passwordTextField.text, password != "", password.isValidPassword() else {
            passwordTextField.becomeFirstResponder()
            showAlert(message: "กรอก password ใหม่") { self.loginBtn.isUserInteractionEnabled = true }
            return
        }

        interactor?.doLogin(request: Login.DoLogin.Request(email: email, password: password))
    }

    private func showAlert(message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in completion?() })
        present(alert, animated: true)
    }
}

// MARK: - LoginDisplayLogic

extension LoginViewController: LoginDisplayLogic {
    func displayLoginSuccess() {
        loginBtn.isUserInteractionEnabled = true
        if let response = (interactor as? LoginDataStore)?.loginResponse {
            UserProfileManager.setUserDefault(response)
        }
        router?.routeToTodoList()
    }

    func displayLoginError(viewModel: Login.DoLogin.ViewModel) {
        loginBtn.isUserInteractionEnabled = true
        showAlert(message: viewModel.errorMessage ?? "")
    }
}
