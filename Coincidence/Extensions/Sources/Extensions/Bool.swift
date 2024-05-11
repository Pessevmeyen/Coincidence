//
//  Bool.swift
//
//
//  Created by Furkan MobBook on 11.05.2024.
//

import Foundation

public extension Bool? {
    var boolValue: Bool {
        self ?? false
    }
}
