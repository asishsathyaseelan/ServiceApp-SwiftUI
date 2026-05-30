//
//  StatusBadgeView.swift
//  ServiceApp
//
//  Created by Asish Sathyaseelan on 30/05/26.
//

import SwiftUI
import ServicesSampleData

struct StatusBadgeView: View {
    
    let status: ServiceStatus

    var body: some View {
        Text(status.displayName)
            .font(.caption2)
            .fontWeight(.semibold)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(backgroundColor.opacity(0.15))
            .foregroundStyle(backgroundColor)
            .clipShape(Capsule())
    }

    
    private var backgroundColor: Color {
        switch status {
        case .active:     return .green
        case .scheduled:  return .blue
        case .completed:  return .gray
        case .inProgress: return .orange
        case .urgent:     return .red
        }
    }
}

#Preview {
    StatusBadgeView(status: ServiceStatus(rawValue: "Check")!)
}
