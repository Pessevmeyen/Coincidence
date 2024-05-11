//
//  Int.swift
//
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import Foundation

public extension Int? {
    var intValue: Int {
        self ?? .zero
    }
}
