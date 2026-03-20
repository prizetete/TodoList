//
//  TodoDetailPresenter.swift
//  TodoApp
//

import Foundation

protocol TodoDetailPresentationLogic {
    func presentFetchedTask(response: TodoDetail.FetchTask.Response)
    func presentUpdateTask(response: TodoDetail.UpdateTask.Response)
}

class TodoDetailPresenter: TodoDetailPresentationLogic {
    weak var viewController: TodoDetailDisplayLogic?

    func presentFetchedTask(response: TodoDetail.FetchTask.Response) {
        if let error = response.error {
            let vm = TodoDetail.FetchTask.ViewModel(description: "", errorMessage: error.localizedDescription)
            viewController?.displayFetchedTaskError(viewModel: vm)
        } else {
            let vm = TodoDetail.FetchTask.ViewModel(description: response.task?.description ?? "")
            viewController?.displayFetchedTask(viewModel: vm)
        }
    }

    func presentUpdateTask(response: TodoDetail.UpdateTask.Response) {
        if let error = response.error {
            let vm = TodoDetail.UpdateTask.ViewModel(errorMessage: error.localizedDescription)
            viewController?.displayUpdateTaskError(viewModel: vm)
        } else {
            let message = response.action == .completed ? "This task is completed" : "Update Success"
            let vm = TodoDetail.UpdateTask.ViewModel(successMessage: message, action: response.action)
            viewController?.displayUpdateTaskSuccess(viewModel: vm)
        }
    }
}
