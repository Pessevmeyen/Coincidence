//
//  HomeViewController.swift
//  Coincidence
//
//  Created by Furkan MobBook on 7.05.2024.
//

import UIKit

protocol HomeDisplayLogic: AnyObject {
    func displayUIElements(viewModel: Home.Fetch.ViewModel)
}

final class HomeViewController: UIViewController {
    @IBOutlet var tableView: UITableView!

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

extension HomeViewController: HomeDisplayLogic {
    func displayUIElements(viewModel: Home.Fetch.ViewModel) {
        title = viewModel.title
    }
}
