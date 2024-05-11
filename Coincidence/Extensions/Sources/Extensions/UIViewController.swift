//
//  UIViewController.swift
//
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import Foundation
import UIKit


/// An extension providing a method to display an alert message within a view controller.
public extension UIViewController {
    /// Displays an alert message with a specified action.
    ///
    /// - Parameters:
    ///   - message: The message to display in the alert.
    ///   - action: An optional closure to execute when the user dismisses the alert.
    func showAlert(message: String, action: (() -> Void)? = nil) {
        // Create an alert controller with the provided message
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)

        // Add an "Okay" action to the alert
        alert.addAction(UIAlertAction(title: "Okay", style: .default, handler: { _ in
            // Execute the action closure if provided
            action?()
        }))

        // Ensure UI updates are performed on the main thread
        DispatchQueue.main.async { [weak self] in
            // Present the alert within the current view controller
            guard let self = self else { return }
            self.present(alert, animated: true, completion: nil)
        }
    }
}
