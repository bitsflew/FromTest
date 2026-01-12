//
//  NavifationRouter.swift
//  FromTest
//
//  Created by Henk on 12/01/2026.
//
import SwiftUI

@Observable
final class NavigationRouter {
    var path = NavigationPath()

    func push<T: Hashable>(_ route: T) {
        path.append(route)
    }

    func pop() {
        path.removeLast()
    }

    func reset() {
        path = NavigationPath()
    }
}


