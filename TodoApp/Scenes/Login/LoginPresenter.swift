//
//  LoginPresenter.swift
//  TodoApp
//

import Foundation

protocol LoginPresentationLogic {
    func presentLogin(response: Login.DoLogin.Response)
}

class LoginPresenter: LoginPresentationLogic {
    weak var viewController: LoginDisplayLogic?

    func presentLogin(response: Login.DoLogin.Response) {
        if let error = response.error {
            let vm = Login.DoLogin.ViewModel(errorMessage: error.localizedDescription)
            viewController?.displayLoginError(viewModel: vm)
        } else {
            viewController?.displayLoginSuccess()
        }
    }
}
