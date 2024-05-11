//
//  UIApplication.swift
//
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import Foundation
import UIKit

/// An extension on `UIApplication` providing a method to retrieve a view controller from a storyboard.
public extension UIApplication {

    /// Retrieves a view controller of a specified type from a storyboard.
    ///
    /// - Parameters:
    ///   - named: The name of the storyboard where the view controller is located. If `nil`, attempts to derive the storyboard name from the view controller class name.
    ///   - isInitialViewController: A boolean flag indicating whether the desired view controller is the initial view controller of the storyboard. Default is `true`.
    /// - Returns: A view controller of the specified type.
    ///
    /// - Important: This method assumes that the view controller class name and storyboard identifier are the same. Ensure this convention is followed for proper functionality.
    ///
    /// - Note: If `isInitialViewController` is `true`, attempts to instantiate the initial view controller from the specified storyboard. If `false`, attempts to instantiate the view controller directly using its class name as the storyboard identifier.
    ///
    /// - Warning: If the view controller cannot be instantiated, a fatal error will occur.
    class func getViewController<T: UIViewController>(
        inScene named: String? = nil,
        isInitialViewController: Bool = true
    ) -> T {
        let controllerName = String(describing: T.self)
        let storyboardName = named ?? substringStoryboardName(withViewControllerName: controllerName)

        if isInitialViewController,
           let viewController = UIStoryboard(
               name: String(storyboardName), bundle: nil
           ).instantiateInitialViewController() as? T {
            return viewController
        } else if let viewController = UIStoryboard(
            name: String(storyboardName), bundle: nil
        ).instantiateViewController(withIdentifier: controllerName) as? T {
            return viewController
        } else {
            fatalError("InstantiateInitialViewController not found")
        }
    }

    private class func substringStoryboardName(withViewControllerName controllerName: String) -> String {
        let viewControllerName = controllerName
        if let range = viewControllerName.range(of: "ViewController") {
            return String(viewControllerName[..<range.lowerBound])
        } else {
            return controllerName
        }
    }

    /// Returns the topmost view controller currently presented in the window hierarchy.
    ///
    /// This method recursively traverses the view controller hierarchy to find the topmost visible view controller.
    ///
    /// - Parameter controller: The starting point of the traversal. If `nil`, the root view controller of the key window is used.
    /// - Returns: The topmost view controller in the hierarchy, or `nil` if none is found.
    func topViewController(
        controller: UIViewController? = UIApplication.shared.keyWindow?.rootViewController
    ) -> UIViewController? {
        if let navigationController = controller as? UINavigationController {
            // If the current controller is a navigation controller, recurse to find the top view controller in its stack.
            return topViewController(controller: navigationController.visibleViewController)
        }
        if let tabController = controller as? UITabBarController {
            // If the current controller is a tab bar controller, check its selected view controller and recurse accordingly.
            if let selected = tabController.selectedViewController as? UINavigationController {
                return topViewController(controller: selected.visibleViewController)
            }
            return topViewController(controller: tabController.selectedViewController)
        }
        // If the current controller has presented view controllers, recursively traverse them.
        if let presented = controller?.presentedViewController {
            return topViewController(controller: presented)
        }
        // If none of the above conditions are met, the current controller is considered the top view controller.
        return controller
    }
}
