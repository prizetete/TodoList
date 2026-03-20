//
//  RegisterPresenter.swift
//  TodoApp
//

import Foundation

protocol RegisterPresentationLogic {
    func presentRegister(response: Register.DoRegister.Response)
}

class RegisterPresenter: RegisterPresentationLogic {
    weak var viewController: RegisterDisplayLogic?

    func presentRegister(response: Register.DoRegister.Response) {
        if let error = response.error {
            let vm = Register.DoRegister.ViewModel(errorMessage: error.localizedDescription)
            viewController?.displayRegisterError(viewModel: vm)
        } else {
            viewController?.displayRegisterSuccess()
        }
    }
}
