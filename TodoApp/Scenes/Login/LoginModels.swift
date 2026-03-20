//
//  LoginModels.swift
//  TodoApp
//

import Foundation

enum Login {
    enum DoLogin {
        struct Request {
            var email: String
            var password: String
        }
        struct Response {
            var loginResponse: LoginResponse?
            var error: Error?
        }
        struct ViewModel {
            var errorMessage: String?
        }
    }
}
