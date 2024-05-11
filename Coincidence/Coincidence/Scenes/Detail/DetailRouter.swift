//
//  DetailRouter.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import Components
import Foundation
import SwiftUI

protocol DetailRoutingLogic: AnyObject {
    func routeToDetail(_ viewModel: DetailViewModel, candleData: [ChartGraphModel])
}

protocol DetailDataPassing: AnyObject {
    var dataStore: DetailDataStore? { get }
}

final class DetailRouter: DetailRoutingLogic, DetailDataPassing {
    
    weak var viewController: DetailViewController?
    var dataStore: DetailDataStore?
    
    func routeToDetail(_ viewModel: DetailViewModel, candleData: [ChartGraphModel]) {
        let swiftUIView = DetailView(viewModel: viewModel, candleData: candleData)
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            let hostingController = UIHostingController(rootView: swiftUIView)
            guard let viewController,
                    let contentView = viewController.contentView else {
                return
            }
            viewController.addChild(hostingController)
            viewController.contentView.addSubview(hostingController.view)
            hostingController.view.anchor(
                attributes: .init(
                    top: contentView.topAnchor,
                    leading: contentView.leadingAnchor,
                    bottom: contentView.bottomAnchor,
                    trailing: contentView.trailingAnchor,
                    width: contentView.frame.width,
                    height: contentView.frame.height,
                    centerX: contentView.centerXAnchor,
                    centerY: contentView.centerYAnchor)
            )
            hostingController.didMove(toParent: viewController.self)
        }
    }
}
