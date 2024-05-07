//
//  HomeViewController.swift
//  Coincidence
//
//  Created by Furkan MobBook on 7.05.2024.
//

import UIKit
import Components

protocol HomeDisplayLogic: AnyObject {
    func displayUIElements(viewModel: Home.Fetch.ViewModel)
    func displayCoins(viewModel: Home.Coins.ViewModel)
}

final class HomeViewController: UIViewController {
    @IBOutlet var tableView: UITableView! {
        didSet {
            tableView.register(CoinTableViewCell.self)
            tableView.dataSource = self
            tableView.delegate = self
            tableView.tableHeaderView = UIView()
        }
    }

    var viewModel: Home.Coins.ViewModel?

    var interactor: HomeBusinessLogic?
    var router: (HomeRoutingLogic & HomeDataPassing)?

    // MARK: Object lifecycle
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setup()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        interactor?.fetchUIElements()
    }

    // MARK: Setup
    
    private func setup() {
        let viewController = self
        let interactor = HomeInteractor()
        let presenter = HomePresenter()
        let router = HomeRouter()
        viewController.interactor = interactor
        viewController.router = router
        interactor.presenter = presenter
        presenter.viewController = viewController
        router.viewController = viewController
        router.dataStore = interactor
    }
}

extension HomeViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel?.title.count ?? .zero
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: CoinTableViewCell = tableView.dequeueCell(indexPath: indexPath)
        cell.selectionStyle = .none
        guard let model = viewModel?.model else { return UITableViewCell() }
        cell.configure(viewModel: model)
        return cell
    }
}

extension HomeViewController: HomeDisplayLogic {
    func displayUIElements(viewModel: Home.Fetch.ViewModel) {
        title = viewModel.title
    }

    func displayCoins(viewModel: Home.Coins.ViewModel) {
        self.viewModel = viewModel
    }
}
