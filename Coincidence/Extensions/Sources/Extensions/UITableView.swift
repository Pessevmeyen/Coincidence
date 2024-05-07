//
//  UITableView.swift
//
//
//  Created by Furkan MobBook on 7.05.2024.
//

import UIKit

public extension UITableView {
    /// Registers a table view cell when it is created programmatically.
    /// Cell class name and identifier name should as same as the cell.
    /// - Parameters:
    ///   - type: Type of the cell.
    func register(_ type: UITableViewCell.Type) {
        register(type, forCellReuseIdentifier: type.identifier)
    }

    /// Returns a reusable table-view cell object for the specified reuse identifier with indexPath
    /// - Parameters:
    ///   - type: Type of the cell.
    ///   - indexPath: The index path specifying the location of the cell.
    /// - Returns: A valid UICollectionReusableView object with type specified type.
    func dequeueCell<CellType: UITableViewCell>(indexPath: IndexPath) -> CellType {
        guard let cell = dequeueReusableCell(withIdentifier: CellType.identifier, for: indexPath) as? CellType else {
            fatalError("Wrong type of cell \(CellType.Type.self)")
        }
        return cell
    }
}
