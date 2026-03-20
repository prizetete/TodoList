//
//  RegisterModels.swift
//  TodoApp
//

import Foundation

enum Register {
    enum DoRegister {
        struct Request {
            var email: String
            var password: String
            var name: String
            var age: Int
        }
        struct Response {
            var error: Error?
        }
        struct ViewModel {
            var errorMessage: String?
        }
    }
}
