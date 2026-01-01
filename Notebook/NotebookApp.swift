//
//  NotebookApp.swift
//  Notebook
//
//  Created by Jörg Klausewitz on 29.12.25.
//

import SwiftUI
import SwiftData

@main
struct NotebookApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [
                    Note.self
                ])
        }
    }
}
