import SwiftUI
import ServicesSampleData

struct ServicesListView: View {

    @StateObject private var viewModel = ServicesViewModel()

    var body: some View {
        List(viewModel.filteredServices) { service in

            
            ZStack {
                NavigationLink(value: service) { EmptyView() }
                    .opacity(0)
                ServiceRowView(
                    service: service,
                    formattedDate: viewModel.formattedDate(for: service)
                )
            }
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets())
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(Color(.systemGroupedBackground))
        .navigationDestination(for: Service.self) { service in
            ServiceDetailView(service: service)
        }
        .searchable(
            text: $viewModel.searchText,
            placement: .navigationBarDrawer(displayMode: .always),
            prompt: "Search"
        )
        .refreshable {
            await viewModel.refresh()
        }
        .overlay {
            if viewModel.filteredServices.isEmpty && !viewModel.searchText.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 48))
                        .foregroundStyle(.secondary)
                    Text("No Results")
                        .font(.headline)
                    Text("No services match \"\(viewModel.searchText)\"")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
            }
        }
        .navigationTitle("Services")
        .navigationBarTitleDisplayMode(.inline)   
    }
}
