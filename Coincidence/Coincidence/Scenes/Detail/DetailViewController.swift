//
//  DetailViewController.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import UIKit
import Components
import SwiftUI

protocol DetailDisplayLogic: AnyObject {
    func displayUIElements(viewModel: Detail.Fetch.ViewModel)
    func displayWarning(errorModel: Detail.Warning.ViewModel)
}

final class DetailViewController: UIViewController {
    @IBOutlet var contentView: UIView!

    var interactor: DetailBusinessLogic?
    var router: (DetailRoutingLogic & DetailDataPassing)?
    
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
        interactor?.fetchCoinDetail()
    }

    // MARK: Setup
    
    private func setup() {
        let viewController = self
        let interactor = DetailInteractor()
        let presenter = DetailPresenter()
        let router = DetailRouter()
        viewController.interactor = interactor
        viewController.router = router
        interactor.presenter = presenter
        presenter.viewController = viewController
        router.viewController = viewController
        router.dataStore = interactor
    }
}

extension DetailViewController: DetailDisplayLogic {
    func displayUIElements(viewModel: Detail.Fetch.ViewModel) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            title = viewModel.title
            router?.routeToDetail(viewModel.viewModel, candleData: viewModel.candleData)
        }
    }

    func displayWarning(errorModel: Detail.Warning.ViewModel) {
        showAlert(message: errorModel.message)
    }
}
