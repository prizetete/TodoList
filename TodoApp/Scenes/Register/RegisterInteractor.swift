//
//  RegisterInteractor.swift
//  TodoApp
//

import Foundation

protocol RegisterBusinessLogic {
    func doRegister(request: Register.DoRegister.Request)
}

class RegisterInteractor: RegisterBusinessLogic {
    var presenter: RegisterPresentationLogic?
    var worker = TodoWorker()

    func doRegister(request: Register.DoRegister.Request) {
        worker.register(email: request.email, password: request.password, name: request.name, age: request.age) { [weak self] error in
            let res = Register.DoRegister.Response(error: error)
            self?.presenter?.presentRegister(response: res)
        }
    }
}
