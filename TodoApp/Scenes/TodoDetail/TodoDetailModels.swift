//
//  TodoDetailModels.swift
//  TodoApp
//

import Foundation

enum TodoDetail {
    enum FetchTask {
        struct Request {
            var id: String
        }
        struct Response {
            var task: TaskResponse?
            var error: Error?
        }
        struct ViewModel {
            var description: String
            var errorMessage: String?
        }
    }

    enum UpdateTask {
        struct Request {
            var id: String
            var description: String
            var action: EditAction
        }
        struct Response {
            var action: EditAction
            var error: Error?
        }
        struct ViewModel {
            var successMessage: String?
            var errorMessage: String?
            var action: EditAction?
        }
    }
}
