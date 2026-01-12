//
//  CustomerDetailView.swift
//  FromTest
//
//  Created by Henk on 11/01/2026.
//

import SwiftUI


struct CustomerDetailView: View {
    @Environment(CustomerTable.self) private var table
    @Environment(\.dismiss) private var dismiss
    @Environment(NavigationRouter.self) private var router

    @FocusState private var isEditing: Bool
    
    @State
    var customer: Customer
    
    @State
    private var originalCustomer: Customer
    

    @State
    var hasUnsavedChanges = true

    @State
    var showDiscard = false
    
    init(customer: Customer) {
        self.customer = customer
        self.originalCustomer = customer
    }
    
    var wasChanged: Bool {
        customer != originalCustomer
    }

    var body: some View {
        Form {
            Section("Customer Information") {
                TextField("Name", text: $customer.name)
                    .textFieldStyle(.roundedBorder)
                    .focused($isEditing)
                
                TextField("Address", text: $customer.address)
                    .textFieldStyle(.roundedBorder)
                    .focused($isEditing)
                
                TextField("City", text: $customer.city)
                    .textFieldStyle(.roundedBorder)
                    .focused($isEditing)
                
                let formatter = Date.FormatStyle()
                    .year()
                    .month(.abbreviated)
                    .day()
                    //.hour().minute()
                
                let formatter2 = Date.FormatStyle()
                    .year()
                    .month(.abbreviated)
                    .day()
                    .hour().minute()
                
                TextField("Date",value: $customer.date, format: formatter2)
                    .textFieldStyle(.roundedBorder)
                    .focused($isEditing)
                
                TextField("Date",value: $customer.date, format: formatter)
                    .textFieldStyle(.roundedBorder)
                    .focused($isEditing)
                
            }
        }
        .padding()
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigation) {
                Button("Klanten") {
                    router.pop()
                }
                .disabled(wasChanged)
            }

            ToolbarItemGroup {
                Button("Herstel") {
                    isEditing = false
                    customer = originalCustomer
                }
                .disabled(!wasChanged)
                .keyboardShortcut(.cancelAction)

                Spacer()

                Button("Bewaar") {
                    isEditing = false
                    table.set(customer: customer)
                    originalCustomer = customer
                   
                }
                .keyboardShortcut(.defaultAction)
               .disabled(!wasChanged)
            }
        }
    }
}

#Preview {
    ContentView()
}
