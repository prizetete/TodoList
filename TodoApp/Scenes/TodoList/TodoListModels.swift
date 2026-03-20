//
//  TodoListModels.swift
//  TodoApp
//

import Foundation

enum TodoList {
    enum FetchTasks {
        struct Request {}
        struct Response {
            var tasks: [TaskResponse]?
            var error: Error?
        }
        struct ViewModel {
            var tasks: [TaskItem]
            var errorMessage: String?
            struct TaskItem {
                var id: String
                var description: String
                var isCompleted: Bool
            }
        }
    }

    enum AddTask {
        struct Request {
            var description: String
        }
        struct Response {
            var error: Error?
        }
        struct ViewModel {
            var errorMessage: String?
        }
    }

    enum RemoveTask {
        struct Request {
            var id: String
            var indexPath: IndexPath
        }
        struct Response {
            var indexPath: IndexPath
            var error: Error?
        }
        struct ViewModel {
            var indexPath: IndexPath?
            var errorMessage: String?
        }
    }

    enum Logout {
        struct Request {}
        struct Response {
            var success: Bool
            var error: Error?
        }
        struct ViewModel {
            var errorMessage: String?
        }
    }
}
