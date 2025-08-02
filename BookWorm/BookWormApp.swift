//
//  BookWormApp.swift
//  BookWorm
//
//  Created by Sergey Zakurakin on 7/17/25.
//

import SwiftUI
import SwiftData

@main
struct BookWormApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: BookModel.self)
    }
}
