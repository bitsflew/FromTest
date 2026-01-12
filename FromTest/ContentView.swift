//
//  ContentView.swift
//  FromTest
//
//  Created by Henk on 11/01/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var router = NavigationRouter()
    
    
    @State
    private var refreshToken = UUID()

    
    var body: some View {
        NavigationStack(path: $router.path) {
            CustomerGridView()
                .navigationTitle("Customers")
                .navigationDestination(for: Customer.self) { customer in
                    CustomerDetailView(customer: customer)
                }
                .id(refreshToken)
               
        }
        .environment(router)
    }
}

#Preview {
    ContentView()
}
