//
//  Extension+String.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//

import Foundation

extension String {
    /// Converts the string to a Date object using a specified format.
    /// - Parameter format: The date format string (e.g., "yyyy-MM-dd", "yyyy-MM-dd HH:mm:ss").
    /// - Parameter locale: The locale to use for date parsing. Defaults to `en_US_POSIX` for machine-readable dates.
    /// - Parameter timeZone: The time zone to use for date parsing. Defaults to the current system time zone.
    /// - Returns: A `Date` object if the conversion is successful, otherwise `nil`.
    func toDate(format: String,
                locale: Locale = Locale(identifier: "en_US_POSIX"),
                timeZone: TimeZone = .current) -> Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        dateFormatter.locale = locale
        dateFormatter.timeZone = timeZone
        return dateFormatter.date(from: self)
    }
    
    /// Converts the string to a Date object using a common ISO 8601 format (e.g., "yyyy-MM-dd'T'HH:mm:ssZ").
    /// - Returns: A `Date` object if the conversion is successful, otherwise `nil`.
    func toISODate() -> Date? {
        let dateFormatter = ISO8601DateFormatter()
        // You might configure options like .withFractionalSeconds if needed
        // dateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return dateFormatter.date(from: self)
    }
    
    /// Converts the string to a Date object using a common "yyyy-MM-dd" format.
    /// - Returns: A `Date` object if the conversion is successful, otherwise `nil`.
    func toSimpleDate() -> Date? {
        return self.toDate(format: "yyyy-MM-dd")
    }
    
    /// Converts the string to a Date object using a common "yyyy-MM-dd HH:mm:ss" format.
    /// - Returns: A `Date` object if the conversion is successful, otherwise `nil`.
    func toDateTime() -> Date? {
        return self.toDate(format: "yyyy-MM-dd HH:mm:ss")
    }
    
}
