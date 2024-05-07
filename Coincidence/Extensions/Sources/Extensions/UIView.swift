//
//  UIView.swift
//
//
//  Created by Furkan MobBook on 7.05.2024.
//

import UIKit

public extension UIView {
    /// View identifier with its class name.
    class var identifier: String {
        String(describing: self)
    }

    /// Makes current view's size equal to its superview with optional inset values
    /// - Parameter inset: Inset value for top, bottom, leading, and trailing edges. Default is .zero.
    func fillSuperView(inset: UIEdgeInsets = .zero) {
        guard let superview else { return }

        let anchorAttributes = AnchorAttributes(
            top: superview.topAnchor,
            leading: superview.leadingAnchor,
            bottom: superview.bottomAnchor,
            trailing: superview.trailingAnchor,
            topConstant: inset.top,
            leftConstant: inset.left,
            botConstant: inset.bottom,
            rightConstant: inset.right,
            width: 0,
            height: 0
        )

        anchor(attributes: anchorAttributes)
    }

    /// Aligns the view's edges to given anchors with optional constants.
    ///
    /// This function applies the layout attributes defined in the `AnchorAttributes` struct to the current view.
    /// It sets the view's edge constraints and dimensions based on the specified anchors and constants.
    /// The function also handles optional center alignment, using the `topConstant` and `leftConstant` for horizontal
    /// and vertical centering.
    ///
    ///
    /// - Parameter attributes: A struct of type `AnchorAttributes` that holds the layout attributes.
    /// - Note: The bottom and right constraints are negated, so positive values bring the view closer to its parent's
    /// bottom and right edges.
    ///
    /// Example usage:
    /// ```
    /// childView.anchor(attributes: AnchorAttributes(
    ///     top: parentView.topAnchor,
    ///     leading: parentView.leadingAnchor,
    ///     bot: parentView.bottomAnchor,
    ///     trailing: parentView.trailingAnchor,
    ///     topConstant: 10,
    ///     leftConstant: 10,
    ///     botConstant: 20,
    ///     rightConstant: 20
    /// ))
    /// ```
    func anchor(attributes: AnchorAttributes) {
        translatesAutoresizingMaskIntoConstraints = false

        if let top = attributes.top {
            topAnchor.constraint(equalTo: top, constant: attributes.topConstant).isActive = true
        }
        if let leading = attributes.leading {
            leadingAnchor.constraint(equalTo: leading, constant: attributes.leftConstant).isActive = true
        }
        if let bottom = attributes.bottom {
            bottomAnchor.constraint(equalTo: bottom, constant: -attributes.botConstant).isActive = true
        }
        if let trailing = attributes.trailing {
            trailingAnchor.constraint(equalTo: trailing, constant: -attributes.rightConstant).isActive = true
        }
        if attributes.width != 0 {
            widthAnchor.constraint(equalToConstant: attributes.width).isActive = true
        }
        if attributes.height != 0 {
            heightAnchor.constraint(equalToConstant: attributes.height).isActive = true
        }
        if let centerX = attributes.centerX {
            centerXAnchor.constraint(equalTo: centerX, constant: attributes.topConstant).isActive = true
        }
        if let centerY = attributes.centerY {
            centerYAnchor.constraint(equalTo: centerY, constant: attributes.leftConstant).isActive = true
        }
    }
}

public struct AnchorAttributes {
    public var top: NSLayoutYAxisAnchor?
    public var leading: NSLayoutXAxisAnchor?
    public var bottom: NSLayoutYAxisAnchor?
    public var trailing: NSLayoutXAxisAnchor?
    public var topConstant: CGFloat
    public var leftConstant: CGFloat
    public var botConstant: CGFloat
    public var rightConstant: CGFloat
    public var width: CGFloat
    public var height: CGFloat
    public var centerX: NSLayoutXAxisAnchor?
    public var centerY: NSLayoutYAxisAnchor?

    public init(
        top: NSLayoutYAxisAnchor? = nil,
        leading: NSLayoutXAxisAnchor? = nil,
        bottom: NSLayoutYAxisAnchor? = nil,
        trailing: NSLayoutXAxisAnchor? = nil,
        topConstant: CGFloat = 0,
        leftConstant: CGFloat = 0,
        botConstant: CGFloat = 0,
        rightConstant: CGFloat = 0,
        width: CGFloat = 0,
        height: CGFloat = 0,
        centerX: NSLayoutXAxisAnchor? = nil,
        centerY: NSLayoutYAxisAnchor? = nil
    ) {
        self.top = top
        self.leading = leading
        self.bottom = bottom
        self.trailing = trailing
        self.topConstant = topConstant
        self.leftConstant = leftConstant
        self.botConstant = botConstant
        self.rightConstant = rightConstant
        self.width = width
        self.height = height
        self.centerX = centerX
        self.centerY = centerY
    }
}
