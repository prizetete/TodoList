//
//  TodoListPresenter.swift
//  TodoApp
//

import Foundation

protocol TodoListPresentationLogic {
    func presentFetchedTasks(response: TodoList.FetchTasks.Response)
    func presentAddTask(response: TodoList.AddTask.Response)
    func presentRemoveTask(response: TodoList.RemoveTask.Response)
    func presentLogout(response: TodoList.Logout.Response)
}

class TodoListPresenter: TodoListPresentationLogic {
    weak var viewController: TodoListDisplayLogic?

    func presentFetchedTasks(response: TodoList.FetchTasks.Response) {
        if let error = response.error {
            let vm = TodoList.FetchTasks.ViewModel(tasks: [], errorMessage: error.localizedDescription)
            viewController?.displayFetchedTasksError(viewModel: vm)
            return
        }
        let items = (response.tasks ?? []).map { task in
            TodoList.FetchTasks.ViewModel.TaskItem(
                id: task._id ?? "",
                description: task.description ?? "",
                isCompleted: task.completed ?? false
            )
        }
        let vm = TodoList.FetchTasks.ViewModel(tasks: items)
        viewController?.displayFetchedTasks(viewModel: vm)
    }

    func presentAddTask(response: TodoList.AddTask.Response) {
        if let error = response.error {
            let vm = TodoList.AddTask.ViewModel(errorMessage: error.localizedDescription)
            viewController?.displayAddTaskError(viewModel: vm)
        } else {
            viewController?.displayAddTaskSuccess()
        }
    }

    func presentRemoveTask(response: TodoList.RemoveTask.Response) {
        if let error = response.error {
            let vm = TodoList.RemoveTask.ViewModel(indexPath: nil, errorMessage: error.localizedDescription)
            viewController?.displayRemoveTaskError(viewModel: vm)
        } else {
            let vm = TodoList.RemoveTask.ViewModel(indexPath: response.indexPath)
            viewController?.displayRemoveTaskSuccess(viewModel: vm)
        }
    }

    func presentLogout(response: TodoList.Logout.Response) {
        if let error = response.error {
            let vm = TodoList.Logout.ViewModel(errorMessage: error.localizedDescription)
            viewController?.displayLogoutError(viewModel: vm)
        } else {
            viewController?.displayLogoutSuccess()
        }
    }
}
