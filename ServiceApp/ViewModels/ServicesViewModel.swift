//
//  ServicesViewModel.swift
//  ServiceApp
//
//  Created by Asish Sathyaseelan on 28/05/26.
//

import Foundation
import Combine
import ServicesSampleData

@MainActor
final class ServicesViewModel: ObservableObject {

    @Published var services: [Service] = []
    @Published var filteredServices: [Service] = []
    @Published var searchText: String = ""

    private var cancellables = Set<AnyCancellable>()

    init() {
        loadServices()
        setupSearch()
    }

    private func loadServices() {
        services = SampleData.generateServices(count: 15)
        filteredServices = services
    }

    private func setupSearch() {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] query in self?.filter(query: query) }
            .store(in: &cancellables)
    }

    private func filter(query: String) {
        filteredServices = query.isEmpty ? services : services.filter {
            $0.title.localizedCaseInsensitiveContains(query) ||
            $0.customerName.localizedCaseInsensitiveContains(query) ||
            $0.description.localizedCaseInsensitiveContains(query)
        }
    }

    func refresh() async {
        try? await Task.sleep(for: .seconds(2.5))
        services = SampleData.generateServices(count: 15)
        filter(query: searchText)
    }

    func formattedDate(for service: Service) -> String {
        DateHelper.formatScheduledDate(service.scheduledDate)
    }
}
