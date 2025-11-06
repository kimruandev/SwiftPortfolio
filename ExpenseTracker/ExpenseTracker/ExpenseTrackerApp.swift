//
//  ExpenseTrackerApp.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI

@main
struct ExpenseTrackerApp: App {
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
