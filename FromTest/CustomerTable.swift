//
//  Database.swift
//  FromTest
//
//  Created by Henk on 11/01/2026.
//

import SwiftUI

enum DeviceState{
    case testDate(Date)
    case testDateConfirmed(Date)
    case testPassed(Date) // submitted
    case testFailed(Date)
    case submitted(Date)
    case success(Date)
    case Failed(Date,String)
}

extension Date {
    static func currentDate() -> Date {
        Calendar.current.startOfDay(for: Date())
    }
}

let testCustomers: [Customer] = [
    Customer(id: 1, name: "Alice Smith", address: "123 Main St", city: "New York"),
    Customer(id: 2, name: "Bob Johnson", address: "456 Oak Ave", city: "San Francisco"),
    Customer(id: 3, name: "Carol White", address: "789 Pine Rd", city: "Chicago"),
    Customer(id: 4, name: "David Brown", address: "101 Maple Dr", city: "Seattle"),
    Customer(id: 5, name: "Emma Wilson", address: "22 Sunset Blvd", city: "Los Angeles")
]

struct Customer: Identifiable, Hashable {
    let id: Int?
    var name: String
    var address: String
    var city: String
    var date: Date?
    
    init() {
        self.id = nil
        self.name = ""
        self.address = ""
        self.city = ""
    }
    
    init(id: Int? = nil, name: String, address: String, city: String) {
        self.id = id
        self.name = name
        self.address = address
        self.city = city
        self.date = Date.currentDate()
    }
}

struct DeviceModel: Identifiable, Hashable {
    let id: Int?
    var expiresAt: Date?
}

@Observable
class CustomerTable {
    @ObservationIgnored
    private var nextId: Int = 10
   
    @ObservationIgnored
    var customers: [Customer] = []
   
    init() {
        self.customers = testCustomers
        nextId = testCustomers.count+1
    }
    
    func get(id: Int) -> Customer? {
        customers[id]
    }
  
    func set(customer: Customer) -> Customer? {
        if let id = customer.id { // update
            
            if let index = customers.firstIndex(where: { $0.id == id}) {
                customers[index] = customer
            }
            
            return customer
        } else { // insert
            let id = nextId
            nextId += 1
            let c = Customer(
                id: id,
                name: customer.name,
                address: customer.address,
                city: customer.city
            )
            customers[id] = c
            
            return c
        }
    }
    
    func fetchAll() -> [Customer] {
        customers
    }
    
    func delete(id: Int) {
        if let index = customers.firstIndex(where: { $0.id == id}) {
            customers.remove(at: index)
        }
    }
}
