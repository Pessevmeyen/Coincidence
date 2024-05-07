//
//  SwiftUIView.swift
//  
//
//  Created by Furkan MobBook on 7.05.2024.
//

import Foundation
import SwiftUI

public extension SwiftUI.View {
    func containInView(_ containerView: UIView, inViewController viewController: UIViewController) {
        let hostingController = containedInViewController(containerView)
        hostingController.didMove(toParent: viewController)
    }

    func containedInView() -> UIView {
        containedInViewController().view
    }

    func containedInViewController(_ containerView: UIView? = nil) -> UIViewController {
        let hostingController = UIHostingController(rootView: self)
        hostingController.view.backgroundColor = .clear
        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
        guard let containerView else {
            return hostingController
        }
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(hostingController.view)
        NSLayoutConstraint.activate([
            hostingController.view.topAnchor.constraint(equalTo: containerView.topAnchor),
            hostingController.view.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            hostingController.view.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            hostingController.view.trailingAnchor.constraint(equalTo: containerView.trailingAnchor)
        ])
        return hostingController
    }
}
