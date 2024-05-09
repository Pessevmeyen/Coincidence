//
//  DetailViewController.swift
//  Coincidence
//
//  Created by Furkan MobBook on 8.05.2024.
//

import UIKit
import Components
import SwiftUI

protocol DetailDisplayLogic: AnyObject {
    func displayUIElements(viewModel: Detail.Fetch.ViewModel)
}

final class DetailViewController: UIViewController {
//    @IBOutlet var stackView: UIStackView!
    @IBOutlet var contentView: UIView!
    
    lazy var detailView: UIView = {
        let view = UIView()
        view.heightAnchor.constraint(equalToConstant: 40).isActive = true
        return view
    }()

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
        title = viewModel.title
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        let swiftUIView = DetailView(viewModel: viewModel.viewModel)
        let hostingController = UIHostingController(rootView: swiftUIView)

        addChild(hostingController)
        contentView.addSubview(hostingController.view)
        hostingController.view.anchor(attributes: .init(top: contentView.topAnchor, leading: contentView.leadingAnchor, bottom: contentView.bottomAnchor, trailing: contentView.trailingAnchor, width: contentView.frame.width, height: contentView.frame.height, centerX: contentView.centerXAnchor, centerY: contentView.centerYAnchor))
        view.backgroundColor = .brown
//        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
//        NSLayoutConstraint.activate([
//            hostingController.view.topAnchor.constraint(equalTo: contentView.topAnchor),
//            hostingController.view.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
//            hostingController.view.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
//            hostingController.view.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
//            hostingController.view.heightAnchor.constraint(equalTo: contentView.heightAnchor),
//            hostingController.view.widthAnchor.constraint(equalTo: contentView.widthAnchor),
//        ])
        hostingController.didMove(toParent: self)
    }
}
