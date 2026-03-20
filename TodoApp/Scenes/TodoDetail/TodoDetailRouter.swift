//
//  TodoDetailRouter.swift
//  TodoApp
//

import UIKit

protocol TodoDetailRoutingLogic {
    func routeBack()
}

class TodoDetailRouter: TodoDetailRoutingLogic {
    weak var viewController: TodoDetailViewController?

    func routeBack() {
        viewController?.navigationController?.popViewController(animated: true)
    }
}
