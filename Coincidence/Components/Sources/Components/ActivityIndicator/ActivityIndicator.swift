//
//  ActivityIndicator.swift
//
//
//  Created by Furkan Eruçar on 9.05.2024.
//

import Foundation
import UIKit

/// A singleton class for managing and displaying activity indicators.
public final class ActivityIndicator {
    /// The shared instance of the `ActivityIndicator` class.
    public static let shared = ActivityIndicator()

    /// A boolean value indicating whether the activity indicator is currently being displayed.
    var isShowing = false

    /// The UIActivityIndicatorView used for displaying the activity indicator.
    private var activityIndicator: UIActivityIndicatorView? = nil

    /// The background view containing the activity indicator.
    private lazy var backgroundView: UIView = {
        let backgroundView = UIView()
        backgroundView.frame = UIScreen.main.bounds
        backgroundView.backgroundColor = UIColor.black.withAlphaComponent(0.5)

        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.activityIndicator = UIActivityIndicatorView()
            let animationView = self.activityIndicator
            animationView?.contentMode = .scaleAspectFit
            animationView?.frame = CGRect(origin: .zero, size: CGSize(width: 150, height: 150))
            animationView?.center = backgroundView.center
            animationView?.startAnimating()

            backgroundView.addSubview(animationView ?? UIView())
        }

        return backgroundView
    }()

    /// Displays the activity indicator on the specified view.
    ///
    /// - Parameter view: The view on which the activity indicator should be displayed. If `nil`, the key window will be used.
    public func show(view: UIView? = nil) {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            let targetView = view ?? UIApplication.shared.windows.filter(\.isKeyWindow).first
            guard let target = targetView, !self.isShowing else { return }
            self.isShowing = true
            UIApplication.shared.topViewController()?.view.endEditing(false)
            target.addSubview(self.backgroundView)
        }
    }

    /// Hides the activity indicator.
    public func hide() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.backgroundView.removeFromSuperview()
            self.isShowing = false
        }
    }
}
