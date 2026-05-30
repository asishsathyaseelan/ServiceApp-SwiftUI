//
//  ContentView.swift
//  ServiceApp
//
//  Created by Asish Sathyaseelan on 28/05/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
//        VStack {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            Text("Hello, world!")
//        }
//        .padding()
        NavigationStack {
                    ServicesListView()
                }
    }
}

#Preview {
    ContentView()
}
