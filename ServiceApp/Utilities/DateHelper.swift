//
//  DateHelper.swift
//  ServiceApp
//
//  Created by Asish Sathyaseelan on 28/05/26.
//

import Foundation

struct DateHelper {
    static func formatScheduledDate(_ isoString: String) -> String {
        let isoFormatter = ISO8601DateFormatter()
        guard let date = isoFormatter.date(from: isoString) else { return isoString }

        let timeFormatter = DateFormatter()
        timeFormatter.dateFormat = "h:mm a"
        timeFormatter.amSymbol = "AM"
        timeFormatter.pmSymbol = "PM"
        let timeString = timeFormatter.string(from: date)

        let calendar = Calendar.current
        if calendar.isDateInToday(date)     { return "Today, \(timeString)" }
        if calendar.isDateInTomorrow(date)  { return "Tomorrow, \(timeString)" }
        if calendar.isDateInYesterday(date) { return "Yesterday, \(timeString)" }

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy"
        return "\(dateFormatter.string(from: date)), \(timeString)"
    }

    static func dateOnly(_ isoString: String) -> String {
        let isoFormatter = ISO8601DateFormatter()
        guard let date = isoFormatter.date(from: isoString) else { return "" }
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy"
        return formatter.string(from: date)
    }

    static func timeOnly(_ isoString: String) -> String {
        let isoFormatter = ISO8601DateFormatter()
        guard let date = isoFormatter.date(from: isoString) else { return "" }
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        formatter.amSymbol = "AM"
        formatter.pmSymbol = "PM"
        return formatter.string(from: date)
    }
}
