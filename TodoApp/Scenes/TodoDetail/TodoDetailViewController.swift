//
//  TodoDetailViewController.swift
//  TodoApp
//

import UIKit

protocol TodoDetailDisplayLogic: AnyObject {
    func displayFetchedTask(viewModel: TodoDetail.FetchTask.ViewModel)
    func displayFetchedTaskError(viewModel: TodoDetail.FetchTask.ViewModel)
    func displayUpdateTaskSuccess(viewModel: TodoDetail.UpdateTask.ViewModel)
    func displayUpdateTaskError(viewModel: TodoDetail.UpdateTask.ViewModel)
}

class TodoDetailViewController: UIViewController {
    // MARK: - IBOutlets

    @IBOutlet var descriptionTextField: UITextField! {
        didSet { descriptionTextField.textColor = .black }
    }
    @IBOutlet var completedBtn: UIButton! {
        didSet {
            completedBtn.layer.cornerRadius = 8.0
            completedBtn.addTarget(self, action: #selector(completedTask), for: .touchUpInside)
        }
    }
    @IBOutlet var updateBtn: UIButton! {
        didSet {
            updateBtn.layer.cornerRadius = 8.0
            updateBtn.addTarget(self, action: #selector(updateTask), for: .touchUpInside)
        }
    }

    // MARK: - VIP

    var interactor: TodoDetailBusinessLogic?
    var router: TodoDetailRoutingLogic?

    func setup() {
        let interactor = TodoDetailInteractor()
        let presenter = TodoDetailPresenter()
        let router = TodoDetailRouter()
        interactor.presenter = presenter
        presenter.viewController = self
        router.viewController = self
        self.interactor = interactor
        self.router = router
    }

    // MARK: - Properties

    var taskId: String!

    // MARK: - View Life Cycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        interactor?.fetchTask(request: TodoDetail.FetchTask.Request(id: taskId))
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        setupView()
    }

    // MARK: - UI Setup

    private func setupView() {
        navigationItem.title = "Edit Task"
        view.backgroundColor = .orange
        navigationController?.navigationBar.barTintColor = .orange
        navigationController?.navigationBar.isTranslucent = false
    }

    // MARK: - Actions

    @objc private func updateTask() {
        interactor?.updateTask(request: TodoDetail.UpdateTask.Request(
            id: taskId,
            description: descriptionTextField.text ?? "",
            action: .update
        ))
    }

    @objc private func completedTask() {
        interactor?.updateTask(request: TodoDetail.UpdateTask.Request(
            id: taskId,
            description: "",
            action: .completed
        ))
    }

    private func showAlert(message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in completion?() })
        present(alert, animated: true)
    }
}

// MARK: - TodoDetailDisplayLogic

extension TodoDetailViewController: TodoDetailDisplayLogic {
    func displayFetchedTask(viewModel: TodoDetail.FetchTask.ViewModel) {
        descriptionTextField.text = viewModel.description
    }

    func displayFetchedTaskError(viewModel: TodoDetail.FetchTask.ViewModel) {
        showAlert(message: viewModel.errorMessage ?? "")
    }

    func displayUpdateTaskSuccess(viewModel: TodoDetail.UpdateTask.ViewModel) {
        showAlert(message: viewModel.successMessage ?? "") { self.router?.routeBack() }
    }

    func displayUpdateTaskError(viewModel: TodoDetail.UpdateTask.ViewModel) {
        showAlert(message: viewModel.errorMessage ?? "")
    }
}
