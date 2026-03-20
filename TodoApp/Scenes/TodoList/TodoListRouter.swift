//
//  TodoListRouter.swift
//  TodoApp
//

import UIKit

protocol TodoListRoutingLogic {
    func routeToTodoDetail(id: String)
    func routeToLogin()
}

class TodoListRouter: TodoListRoutingLogic {
    weak var viewController: TodoListViewController?

    func routeToTodoDetail(id: String) {
        let destinationVC = UIStoryboard(name: "Main", bundle: nil)
            .instantiateViewController(withIdentifier: "TodoDetailControllerID") as! TodoDetailViewController
        destinationVC.taskId = id
        destinationVC.setup()
        viewController?.navigationController?.pushViewController(destinationVC, animated: true)
    }

    func routeToLogin() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "LoginViewControllerID") as! LoginViewController
        vc.setup()
        let nav = UINavigationController(rootViewController: vc)
        UIApplication.shared.windows.filter { $0.isKeyWindow }.first?.rootViewController = nav
        UIApplication.shared.windows.filter { $0.isKeyWindow }.first?.makeKeyAndVisible()
    }
}
