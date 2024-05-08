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
    func displaySortAsPrice()
    func displaySortAsMarketCap()
    func displaySortAs24HVolume()
    func displaySortAsChange()
    func displaySortAsListedAt()
    func displayFilteredCoins(viewModel: Home.SortedCoin.ViewModel)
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
        print(indexPath.row)
    }
}

extension HomeViewController: HomeDisplayLogic {
    func displayUIElements(viewModel: Home.Fetch.ViewModel) {
        title = viewModel.title
        headerTitle.text = viewModel.headerTitle
        sortingButton.layer.cornerRadius = sortingButton.frame.height / 2
//        sortingButton.setTitle(viewModel.initialButtonTitle, for: .normal)
    }

    func displayCoins(viewModel: Home.Coins.ViewModel) {
        self.viewModel = viewModel
        tableView.reloadData()
    }

    func displaySortItems(viewModel: Home.SortItems.ViewModel) {
        sortingButton.menu = viewModel.menu
        sortingButton.showsMenuAsPrimaryAction = true
    }

    func displaySortAsPrice() {
        interactor?.sortAsPrice()
    }

    func displaySortAsMarketCap() {
        interactor?.sortAsMarketCap()
    }

    func displaySortAs24HVolume() {
        interactor?.sortAs24HVolume()
    }

    func displaySortAsChange() {
        interactor?.sortAsChange()
    }

    func displaySortAsListedAt() {
        interactor?.sortAsListedAt()
    }

    func displayFilteredCoins(viewModel: Home.SortedCoin.ViewModel) {
        sortingButton.setTitle(viewModel.buttonTitle, for: .normal)
        self.viewModel?.items = viewModel.items
        tableView.reloadData()
    }
}
