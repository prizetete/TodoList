//
//  LoginRouter.swift
//  TodoApp
//

import UIKit

protocol LoginRoutingLogic {
    func routeToRegister()
    func routeToTodoList()
}

protocol LoginDataPassing {
    var dataStore: LoginDataStore? { get }
}

class LoginRouter: LoginRoutingLogic, LoginDataPassing {
    weak var viewController: LoginViewController?
    var dataStore: LoginDataStore?

    func routeToRegister() {
        let destinationVC = UIStoryboard(name: "Main", bundle: nil)
            .instantiateViewController(withIdentifier: "RegisterViewControllerID") as! RegisterViewController
        destinationVC.setup()
        viewController?.navigationController?.pushViewController(destinationVC, animated: true)
    }

    func routeToTodoList() {
        let destinationVC = UIStoryboard(name: "Main", bundle: nil)
            .instantiateViewController(withIdentifier: "TodoListViewControllerID") as! TodoListViewController
        destinationVC.setup()
        viewController?.navigationController?.pushViewController(destinationVC, animated: true)
    }
}
