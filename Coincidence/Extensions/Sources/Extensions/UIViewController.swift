//
//  UIViewController.swift
//
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import Foundation
import UIKit


public extension UIViewController {
    func showAlert(message: String, action: (() -> Void)? = nil) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(
            UIAlertAction(title: "Okay", style: .default, handler: { _ in
            action?()
        })
        )
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            present(alert, animated: true, completion: nil)
        }
    }
}
