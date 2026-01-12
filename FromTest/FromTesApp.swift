//
//  FromTestApp.swift
//  FromTest
//
//  Created by Henk on 11/01/2026.
//

import SwiftUI

@main
struct FromTestApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(CustomerTable())
        }
    }
}
