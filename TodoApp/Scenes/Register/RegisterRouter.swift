//
//  RegisterRouter.swift
//  TodoApp
//

import UIKit

protocol RegisterRoutingLogic {
    func routeBack()
}

class RegisterRouter: RegisterRoutingLogic {
    weak var viewController: RegisterViewController?

    func routeBack() {
        viewController?.navigationController?.popViewController(animated: true)
    }
}
