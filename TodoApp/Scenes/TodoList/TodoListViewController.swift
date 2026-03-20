//
//  TodoListViewController.swift
//  TodoApp
//

import UIKit

protocol TodoListDisplayLogic: AnyObject {
    func displayFetchedTasks(viewModel: TodoList.FetchTasks.ViewModel)
    func displayFetchedTasksError(viewModel: TodoList.FetchTasks.ViewModel)
    func displayAddTaskSuccess()
    func displayAddTaskError(viewModel: TodoList.AddTask.ViewModel)
    func displayRemoveTaskSuccess(viewModel: TodoList.RemoveTask.ViewModel)
    func displayRemoveTaskError(viewModel: TodoList.RemoveTask.ViewModel)
    func displayLogoutSuccess()
    func displayLogoutError(viewModel: TodoList.Logout.ViewModel)
}

class TodoListViewController: UIViewController {
    // MARK: - IBOutlets

    @IBOutlet var tableView: UITableView! {
        didSet {
            tableView.delegate = self
            tableView.dataSource = self
            tableView.backgroundColor = .white
            tableView.separatorStyle = .none
        }
    }

    // MARK: - VIP

    var interactor: TodoListBusinessLogic?
    var router: TodoListRoutingLogic?

    func setup() {
        let interactor = TodoListInteractor()
        let presenter = TodoListPresenter()
        let router = TodoListRouter()
        interactor.presenter = presenter
        presenter.viewController = self
        router.viewController = self
        self.interactor = interactor
        self.router = router
    }

    // MARK: - Properties

    private var tasks: [TodoList.FetchTasks.ViewModel.TaskItem] = []

    // MARK: - View Life Cycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        fetchTasks()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        setupView()
    }

    // MARK: - UI Setup

    private func setupView() {
        navigationItem.title = "To Do"
        navigationItem.hidesBackButton = true
        view.backgroundColor = .orange
        navigationController?.navigationBar.barTintColor = .orange
        navigationController?.navigationBar.isTranslucent = false

        let logoutBtn = UIBarButtonItem(title: "Logout", style: .plain, target: self, action: #selector(logout))
        logoutBtn.tintColor = .white
        let refreshBtn = UIBarButtonItem(barButtonSystemItem: .refresh, target: self, action: #selector(fetchTasks))
        refreshBtn.tintColor = .white
        navigationItem.rightBarButtonItems = [logoutBtn, refreshBtn]

        let addBtn = UIBarButtonItem(title: "Add", style: .plain, target: self, action: #selector(addTask))
        addBtn.tintColor = .white
        navigationItem.leftBarButtonItem = addBtn
    }

    // MARK: - Actions

    @objc private func fetchTasks() {
        interactor?.fetchTasks(request: TodoList.FetchTasks.Request())
    }

    @objc private func addTask() {
        let alert = UIAlertController(title: "Alert", message: "Add todo task", preferredStyle: .alert)
        alert.addTextField()
        alert.addAction(UIAlertAction(title: "OK", style: .default) { [weak alert] _ in
            let text = alert?.textFields?.first?.text ?? ""
            self.interactor?.addTask(request: TodoList.AddTask.Request(description: text))
        })
        present(alert, animated: true)
    }

    @objc private func logout() {
        let alert = UIAlertController(title: "Alert", message: "Do you want to logout?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
            self.interactor?.logout(request: TodoList.Logout.Request())
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

// MARK: - UITableViewDelegate, UITableViewDataSource

extension TodoListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let task = tasks[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "todoCell") as! TodoCell
        cell.backgroundColor = task.isCompleted ? .green : .white
        cell.todoDescriptionLabel.text = task.description
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let task = tasks[indexPath.row]
        if !task.isCompleted {
            router?.routeToTodoDetail(id: task.id)
        }
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat { 70 }
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat { 70 }

    func tableView(_ tableView: UITableView, editingStyleForRowAt indexPath: IndexPath) -> UITableViewCell.EditingStyle {
        return tasks.isEmpty ? .none : .delete
    }

    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete, !tasks.isEmpty {
            let task = tasks[indexPath.row]
            interactor?.removeTask(request: TodoList.RemoveTask.Request(id: task.id, indexPath: indexPath))
        }
    }
}

// MARK: - TodoListDisplayLogic

extension TodoListViewController: TodoListDisplayLogic {
    func displayFetchedTasks(viewModel: TodoList.FetchTasks.ViewModel) {
        tasks = viewModel.tasks
        tableView.reloadData()
    }

    func displayFetchedTasksError(viewModel: TodoList.FetchTasks.ViewModel) {
        showAlert(message: viewModel.errorMessage ?? "")
    }

    func displayAddTaskSuccess() {
        fetchTasks()
    }

    func displayAddTaskError(viewModel: TodoList.AddTask.ViewModel) {
        showAlert(message: viewModel.errorMessage ?? "")
    }

    func displayRemoveTaskSuccess(viewModel: TodoList.RemoveTask.ViewModel) {
        guard let indexPath = viewModel.indexPath else { return }
        tasks.remove(at: indexPath.row)
        tableView.deleteRows(at: [indexPath], with: .fade)
    }

    func displayRemoveTaskError(viewModel: TodoList.RemoveTask.ViewModel) {
        showAlert(message: viewModel.errorMessage ?? "")
    }

    func displayLogoutSuccess() {
        UserProfileManager.removeUserDefault()
        router?.routeToLogin()
    }

    func displayLogoutError(viewModel: TodoList.Logout.ViewModel) {
        showAlert(message: viewModel.errorMessage ?? "")
    }
}
