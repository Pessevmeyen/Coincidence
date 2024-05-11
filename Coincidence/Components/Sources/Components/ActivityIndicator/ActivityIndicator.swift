//
//  ActivityIndicator.swift
//
//
//  Created by Furkan Eruçar on 9.05.2024.
//

import Foundation
import UIKit

public final class ActivityIndicator {
    public static let shared = ActivityIndicator()

    private var isShowing = false

    private var activityIndicator: UIActivityIndicatorView? = nil

    private lazy var backgroundView: UIView = {
        let backgroundView = UIView()
        backgroundView.frame = UIScreen.main.bounds
        backgroundView.backgroundColor = UIColor.black.withAlphaComponent(0.5)

        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            activityIndicator = UIActivityIndicatorView()
            let animationView = activityIndicator
            animationView?.contentMode = .scaleAspectFit
            animationView?.frame = CGRect(origin: .zero, size: CGSize(width: 150, height: 150))
            animationView?.center = backgroundView.center
            animationView?.startAnimating()

            backgroundView.addSubview(animationView ?? UIView())
        }

        return backgroundView
    }()

    public func show(view: UIView? = nil) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            let targetView = view ?? UIApplication.shared.windows.filter(\.isKeyWindow).first
            guard let view = targetView, !isShowing else { return }
            isShowing = true
            UIApplication.shared.topViewController()?.view.endEditing(false)
            view.addSubview(backgroundView)
        }
    }

    public func hide() {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            backgroundView.removeFromSuperview()
            isShowing = false
        }
    }
}
