//
//  SwiftUIView.swift
//  
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import Foundation
import SwiftUI

/// An extension providing utility methods for working with SwiftUI views.
public extension SwiftUI.View {
    /// Adds the current SwiftUI view to a specified container view within a view controller.
    ///
    /// - Parameters:
    ///   - containerView: The container view to which the SwiftUI view will be added.
    ///   - viewController: The view controller to which the SwiftUI view will be associated.
    func containInView(_ containerView: UIView, inViewController viewController: UIViewController) {
        let hostingController = containedInViewController(containerView)
        hostingController.didMove(toParent: viewController)
    }

    /// Returns the SwiftUI view contained within a UIView.
    ///
    /// - Returns: The UIView containing the SwiftUI view.
    func containedInView() -> UIView {
        containedInViewController().view
    }

    /// Embeds the current SwiftUI view within a UIViewController.
    ///
    /// - Parameter containerView: The optional container view to which the SwiftUI view will be added.
    /// - Returns: The UIViewController containing the SwiftUI view.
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
