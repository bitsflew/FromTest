//
//  CustomerGridView.swift
//  FromTest
//
//  Created by Henk on 11/01/2026.
//

import SwiftUI

struct CustomerGridView: View {
    @Environment(CustomerTable.self) private var table
    @Environment(NavigationRouter.self) private var router

    @State
    var searchText: String = ""

    @State
    private var customers: [Customer] = []

    private let columns = [
        GridItem(.flexible(minimum: 180), spacing: 16)
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(customers) { customer in
                    CustomerCard(customer: customer)
                        .onTapGesture(count: 2) {
                            router.push(customer)
                        }
                }
            }
            .onChange(of: router.path.count) { oldCount, newCount in
                print(oldCount, newCount)
                customers = table.fetchAll()
            }
            .padding()
        }
        .onAppear {
            customers = table.fetchAll()
        }

        .toolbar {
            ToolbarItem(placement: .principal) {
                TextField("Search", text: $searchText)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 500)
            }

            ToolbarItemGroup {
                Button("Nieuw") {
                    router.push(Customer())
                }
                .keyboardShortcut(.cancelAction)
            }
        }
    }
}

struct CustomerCard: View {
    let customer: Customer

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(customer.name)
                .font(.headline)

            Text(customer.address)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(customer.city)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.background)
                .shadow(radius: 2)
        )
    }
}
