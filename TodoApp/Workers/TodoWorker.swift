//
//  TodoWorker.swift
//  TodoApp
//

import Alamofire

class TodoWorker {
    func login(email: String, password: String, completion: @escaping (LoginResponse?, Error?) -> Void) {
        TodoService.shared.login(email: email, password: password) { result in
            switch result {
            case .success(let response): completion(response.value, nil)
            case .failure(let error):   completion(nil, error)
            }
        }
    }

    func register(email: String, password: String, name: String, age: Int, completion: @escaping (Error?) -> Void) {
        TodoService.shared.register(email: email, password: password, name: name, age: age) { result in
            switch result {
            case .success: completion(nil)
            case .failure(let error): completion(error)
            }
        }
    }

    func logout(completion: @escaping (LogoutResponse?, Error?) -> Void) {
        TodoService.shared.logout { result in
            switch result {
            case .success(let response): completion(response.value, nil)
            case .failure(let error):   completion(nil, error)
            }
        }
    }

    func getAllTask(completion: @escaping ([TaskResponse]?, Error?) -> Void) {
        TodoService.shared.getAllTask { result in
            switch result {
            case .success(let response): completion(response.value?.task, nil)
            case .failure(let error):   completion(nil, error)
            }
        }
    }

    func getTaskById(id: String, completion: @escaping (TaskResponse?, Error?) -> Void) {
        TodoService.shared.getTaskById(id: id) { result in
            switch result {
            case .success(let response): completion(response.value?.task, nil)
            case .failure(let error):   completion(nil, error)
            }
        }
    }

    func addTask(description: String, completion: @escaping (Error?) -> Void) {
        TodoService.shared.addTodoTask(description: description) { result in
            switch result {
            case .success: completion(nil)
            case .failure(let error): completion(error)
            }
        }
    }

    func updateTask(id: String, updateValue: String, action: EditAction, completion: @escaping (Error?) -> Void) {
        TodoService.shared.updateTask(id: id, updateValue: updateValue, editAction: action) { result in
            switch result {
            case .success: completion(nil)
            case .failure(let error): completion(error)
            }
        }
    }

    func removeTask(id: String, completion: @escaping (Error?) -> Void) {
        TodoService.shared.removeTask(id: id) { result in
            switch result {
            case .success: completion(nil)
            case .failure(let error): completion(error)
            }
        }
    }
}
