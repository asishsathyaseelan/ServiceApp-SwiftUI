//
//  ServiceExtension.swift
//  ServiceApp
//
//  Created by Asish Sathyaseelan on 30/05/26.
//

import ServicesSampleData

extension ServiceStatus {
    var displayName: String {
        switch self {
        case .active:     return "Active"
        case .scheduled:  return "Scheduled"
        case .completed:  return "Completed"
        case .inProgress: return "In Progress"
        case .urgent:     return "Urgent"
        }
    }
}

extension Priority {
    var displayName: String {
        rawValue.capitalized
    }
}
