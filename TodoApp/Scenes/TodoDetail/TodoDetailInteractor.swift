//
//  TodoDetailInteractor.swift
//  TodoApp
//

import Foundation

protocol TodoDetailBusinessLogic {
    func fetchTask(request: TodoDetail.FetchTask.Request)
    func updateTask(request: TodoDetail.UpdateTask.Request)
}

class TodoDetailInteractor: TodoDetailBusinessLogic {
    var presenter: TodoDetailPresentationLogic?
    var worker = TodoWorker()

    func fetchTask(request: TodoDetail.FetchTask.Request) {
        worker.getTaskById(id: request.id) { [weak self] task, error in
            let res = TodoDetail.FetchTask.Response(task: task, error: error)
            self?.presenter?.presentFetchedTask(response: res)
        }
    }

    func updateTask(request: TodoDetail.UpdateTask.Request) {
        worker.updateTask(id: request.id, updateValue: request.description, action: request.action) { [weak self] error in
            let res = TodoDetail.UpdateTask.Response(action: request.action, error: error)
            self?.presenter?.presentUpdateTask(response: res)
        }
    }
}
