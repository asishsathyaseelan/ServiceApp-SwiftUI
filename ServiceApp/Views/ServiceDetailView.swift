import SwiftUI
import MapKit
import ServicesSampleData

struct ServiceDetailView: View {

    let service: Service

    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: -33.8688, longitude: 151.2093),
        span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
    )

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                
                Map(coordinateRegion: $region, annotationItems: [MapPin()]) { pin in
                    MapMarker(coordinate: pin.coordinate, tint: .red)
                }
                .frame(height: 200)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 20)

               
                HStack(alignment: .top) {
                    Text(service.title)
                        .font(.title2)
                        .fontWeight(.bold)
                    Spacer()
                    StatusBadgeView(status: service.status)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)

                
                VStack(alignment: .leading, spacing: 20) {

                    infoRow(icon: "tabler-user",
                            label: "Customer",
                            value: service.customerName)

                    Divider().padding(.leading, 40)

                    infoRow(icon: "tabler-file-description",
                            label: "Description",
                            value: service.description)

                    Divider().padding(.leading, 40)

                    infoRow(icon: "tabler-clock",
                            label: "Scheduled Time",
                            value: DateHelper.formatScheduledDate(service.scheduledDate))

                    Divider().padding(.leading, 40)

                    infoRow(icon: "tabler-map-pin",
                            label: "Location",
                            value: service.location)

                    Divider().padding(.leading, 40)

                    infoRow(icon: "tabler-message",
                            label: "Service Notes",
                            value: service.serviceNotes)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 32)
            }
        }
        .background(Color(.systemBackground))
        .navigationTitle("Service Detail")
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func infoRow(icon: String, label: String, value: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(icon)
                .resizable()
                .scaledToFit()
                .frame(width: 22, height: 22)
                .foregroundStyle(.blue)

            VStack(alignment: .leading, spacing: 3) {
                Text(label)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(value)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

private struct MapPin: Identifiable {
    let id = UUID()
    let coordinate = CLLocationCoordinate2D(latitude: -33.8688, longitude: 151.2093)
}
