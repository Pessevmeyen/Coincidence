//
//  File.swift
//  
//
//  Created by Furkan MobBook on 10.05.2024.
//

import Foundation

public extension Date {
    /// Returns string from date with specifed format.
    /// - Parameter format: Date format.
    /// Returns string from date with specifed format.
    func string(with format: DateFormatter.Format = .yyyyMMdd) -> String {
        return DateFormatter(withDateFormat: format.rawValue).string(from: self)
    }
}

public extension DateFormatter {
    convenience init(withDateFormat dateFormat: String) {
        self.init()
        dateStyle = .medium
        timeStyle = .none
        self.dateFormat = dateFormat
        amSymbol = "AM"
        pmSymbol = "PM"
        locale = Locale.current
    }

    enum Format: String {
        case yyyyMMdd = "dd/MM/yyyy"
        case HHmm = "HH:mm"
    }
}



