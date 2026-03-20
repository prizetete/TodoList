//
//  LoginInteractor.swift
//  TodoApp
//

import Foundation

protocol LoginBusinessLogic {
    func doLogin(request: Login.DoLogin.Request)
}

protocol LoginDataStore {
    var loginResponse: LoginResponse? { get set }
}

class LoginInteractor: LoginBusinessLogic, LoginDataStore {
    var presenter: LoginPresentationLogic?
    var worker = TodoWorker()
    var loginResponse: LoginResponse?

    func doLogin(request: Login.DoLogin.Request) {
        worker.login(email: request.email, password: request.password) { [weak self] response, error in
            guard let self = self else { return }
            self.loginResponse = response
            let res = Login.DoLogin.Response(loginResponse: response, error: error)
            self.presenter?.presentLogin(response: res)
        }
    }
}
