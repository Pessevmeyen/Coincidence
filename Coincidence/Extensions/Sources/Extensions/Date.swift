//
//  File.swift
//  
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

/// An extension providing utility methods for working with Date objects.
public extension Date {
    /// Returns a string representation of the date using the specified format.
    ///
    /// - Parameter format: The date format to use for the string representation.
    /// - Returns: A string representation of the date using the specified format.
    func string(with format: DateFormatter.Format = .yyyyMMdd) -> String {
        return DateFormatter(withDateFormat: format.rawValue).string(from: self)
    }
}

/// An extension providing utility methods for initializing DateFormatter objects.
public extension DateFormatter {
    /// Initializes a DateFormatter object with the specified date format.
    ///
    /// - Parameter dateFormat: The date format string to use for formatting dates.
    convenience init(withDateFormat dateFormat: String) {
        self.init()
        dateStyle = .medium
        timeStyle = .none
        self.dateFormat = dateFormat
        amSymbol = "AM"
        pmSymbol = "PM"
        locale = Locale.current
    }

    /// An enumeration representing different date formats.
    enum Format: String {
        case yyyyMMdd = "dd/MM/yyyy"
        case HHmm = "HH:mm"
    }
}
