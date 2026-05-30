//
//  PriorityIndicatorView.swift
//  ServiceApp
//
//  Created by Asish Sathyaseelan on 30/05/26.
//


import SwiftUI
import ServicesSampleData

struct PriorityIndicatorView: View {

    let priority: Priority

    var body: some View {
        HStack(spacing: 4) {
            Image("tabler-circle-filled")
                .font(.system(size: 8))
                .foregroundStyle(dotColor)

            Text(priority.displayName)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    private var dotColor: Color {
        switch priority {
        case .low:      return .green
        case .medium:   return .yellow
        case .high:     return .orange
        case .critical: return .red
        }
    }
}
