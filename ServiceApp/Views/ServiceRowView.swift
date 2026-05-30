import SwiftUI
import ServicesSampleData

struct ServiceRowView: View {

    let service: Service
    let formattedDate: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            HStack(alignment: .top) {
                Text(service.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)
                Spacer()
                Circle()
                    .fill(priorityColor)
                    .frame(width: 10, height: 10)
                    .padding(.top, 4)
            }
            
            HStack(spacing: 6) {
                Image("tabler-user")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 14, height: 14)
                    .foregroundStyle(.secondary)
                Text(service.customerName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            
            HStack(alignment: .top, spacing: 6) {
                Image(systemName: "doc.text")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 13, height: 13)
                    .foregroundStyle(.secondary)
                    .padding(.top, 1)
                Text(service.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            
            HStack {
                StatusBadgeView(status: service.status)
                Spacer()
                Text(formattedDate)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.07), radius: 6, x: 0, y: 2)
        .padding(.horizontal, 16)
        .padding(.vertical, 5)
    }

    private var priorityColor: Color {
        switch service.priority {
        case .low:      return .green
        case .medium:   return .yellow
        case .high:     return .blue
        case .critical: return .green
        }
    }
}
