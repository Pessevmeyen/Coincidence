//
//  Bundle.swift
//
//
//  Created by Furkan MobBook on 8.05.2024.
//

import Foundation

public extension Bundle {
    func infoForKey(_ key: String) -> String? {
        (infoDictionary?[key] as? String)?.replacingOccurrences(of: "\\", with: "")
    }
}
