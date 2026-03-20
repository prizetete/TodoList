//
//  TodoListInteractor.swift
//  TodoApp
//

import Foundation

protocol TodoListBusinessLogic {
    func fetchTasks(request: TodoList.FetchTasks.Request)
    func addTask(request: TodoList.AddTask.Request)
    func removeTask(request: TodoList.RemoveTask.Request)
    func logout(request: TodoList.Logout.Request)
}

class TodoListInteractor: TodoListBusinessLogic {
    var presenter: TodoListPresentationLogic?
    var worker = TodoWorker()

    func fetchTasks(request: TodoList.FetchTasks.Request) {
        worker.getAllTask { [weak self] tasks, error in
            let res = TodoList.FetchTasks.Response(tasks: tasks, error: error)
            self?.presenter?.presentFetchedTasks(response: res)
        }
    }

    func addTask(request: TodoList.AddTask.Request) {
        worker.addTask(description: request.description) { [weak self] error in
            let res = TodoList.AddTask.Response(error: error)
            self?.presenter?.presentAddTask(response: res)
        }
    }

    func removeTask(request: TodoList.RemoveTask.Request) {
        worker.removeTask(id: request.id) { [weak self] error in
            let res = TodoList.RemoveTask.Response(indexPath: request.indexPath, error: error)
            self?.presenter?.presentRemoveTask(response: res)
        }
    }

    func logout(request: TodoList.Logout.Request) {
        worker.logout { [weak self] response, error in
            let res = TodoList.Logout.Response(success: response?.status ?? false, error: error)
            self?.presenter?.presentLogout(response: res)
        }
    }
}
