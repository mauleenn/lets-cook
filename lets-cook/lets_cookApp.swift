//
//  lets_cookApp.swift
//  lets-cook
//
//  Created by Mauleen Ndlovu on 11/12/25.
//

import SwiftUI

@main
struct lets_cookApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
