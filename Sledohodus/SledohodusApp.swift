//
//  SledohodusApp.swift
//  Sledohodus
//
//  Created by Maxim on 22. 11. 2025..
//

import SwiftUI

@main
struct SledohodusApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
