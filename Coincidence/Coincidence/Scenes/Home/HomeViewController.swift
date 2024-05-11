//
//  HomeViewController.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import UIKit
import Components

protocol HomeDisplayLogic: AnyObject {
    func displayUIElements(viewModel: Home.Fetch.ViewModel)
    func displayCoins(viewModel: Home.Coins.ViewModel)
    func displaySortItems(viewModel: Home.SortItems.ViewModel)
    func displaySortAsPrice(viewModel: Home.SortType.ViewModel)
    func displaySortAsMarketCap(viewModel: Home.SortType.ViewModel)
    func displaySortAs24HVolume(viewModel: Home.SortType.ViewModel)
    func displaySortAsChange(viewModel: Home.SortType.ViewModel)
    func displaySortAsListedAt(viewModel: Home.SortType.ViewModel)
    func displayFilteredCoins(viewModel: Home.SortedCoin.ViewModel)
    func displayDetail()
    func displayWarning(errorModel: Home.Warning.ViewModel)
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

    @IBOutlet var headerTitle: UILabel!
    @IBOutlet var sortingButton: UIButton!

    var viewModel: Home.Coins.ViewModel?

    let refreshControl = UIRefreshControl()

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
        interactor?.fetchCoinList()
        interactor?.fetchSortItems()
        configureRefreshControl()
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

    private func configureButton(title: String, imageName: String) {
        sortingButton.setTitle(title, for: .normal)
        sortingButton.setImage(UIImage(systemName: imageName), for: .normal)
    }

    private func configureRefreshControl() {
        refreshControl.attributedTitle = NSAttributedString(string: Constants.Home.refreshTitle)
        refreshControl.addTarget(self, action: #selector(self.refresh(_:)), for: .valueChanged)
        tableView.addSubview(refreshControl)
    }

    @objc func refresh(_ sender: AnyObject) {
        interactor?.fetchCoinList()
    }
}

extension HomeViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel?.items.count ?? .zero
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: CoinTableViewCell = tableView.dequeueCell(indexPath: indexPath)
        cell.selectionStyle = .none
        guard let model = viewModel?.items[indexPath.row] else { return UITableViewCell() }
        cell.configure(viewModel: model)
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        ActivityIndicator.shared.show()
        interactor?.navigateToDetail(request: .init(index: indexPath.row))
    }
}

extension HomeViewController: HomeDisplayLogic {
    func displayUIElements(viewModel: Home.Fetch.ViewModel) {
        title = viewModel.title
        headerTitle.text = viewModel.headerTitle
        sortingButton.layer.cornerRadius = sortingButton.frame.height / 2
    }

    func displayCoins(viewModel: Home.Coins.ViewModel) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            configureButton(title: "", imageName: viewModel.imageName)
            refreshControl.endRefreshing()
            self.viewModel = viewModel
            tableView.reloadData()
        }
    }

    func displaySortItems(viewModel: Home.SortItems.ViewModel) {
        sortingButton.menu = viewModel.menu
        sortingButton.showsMenuAsPrimaryAction = true
    }

    func displayFilteredCoins(viewModel: Home.SortedCoin.ViewModel) {
        configureButton(title: viewModel.buttonTitle, imageName: viewModel.imageName)
        self.viewModel?.items = viewModel.items
        tableView.reloadData()
    }

    func displayDetail() {
        router?.routeToDetail()
    }

    func displayWarning(errorModel: Home.Warning.ViewModel) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            refreshControl.endRefreshing()
        }
        showAlert(message: errorModel.message)
    }
}

extension HomeViewController {
    func displaySortAsPrice(viewModel: Home.SortType.ViewModel) {
        interactor?.sortAsPrice(request: .init(isHigherToLower: viewModel.isHigherToLower))
    }

    func displaySortAsMarketCap(viewModel: Home.SortType.ViewModel) {
        interactor?.sortAsMarketCap(request: .init(isHigherToLower: viewModel.isHigherToLower))
    }

    func displaySortAs24HVolume(viewModel: Home.SortType.ViewModel) {
        interactor?.sortAs24HVolume(request: .init(isHigherToLower: viewModel.isHigherToLower))
    }

    func displaySortAsChange(viewModel: Home.SortType.ViewModel) {
        interactor?.sortAsChange(request: .init(isHigherToLower: viewModel.isHigherToLower))
    }

    func displaySortAsListedAt(viewModel: Home.SortType.ViewModel) {
        interactor?.sortAsListedAt(request: .init(isHigherToLower: viewModel.isHigherToLower))
    }
}
