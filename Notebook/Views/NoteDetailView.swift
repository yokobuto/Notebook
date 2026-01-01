//
//  NoteDetailView.swift
//  Notebook
//
//  Created by Jörg Klausewitz on 30.12.25.
//

import SwiftUI
import SwiftData

struct NoteDetailView: View {
    
    // @Bindable makes the SwiftData object directly editable.
    // Changes to text fields are automatically registered.
    @Bindable var note: Note
    
    var body: some View {
        // IMPORTANT: NO NavigationStack here!
        // We are already inside a stack (from ContentView).
        
        VStack {
            TextField("Name", text: $note.name)
                .font(.title)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
            
            // TextEditor often needs a little help with layout
            TextEditor(text: $note.body)
                .padding(4)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                )
            
            Spacer()
        }
        .padding()
        .navigationTitle("Edit Note") // Title for the NavBar
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    // To make the Preview work, we need to simulate a container
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Note.self, configurations: config)
        let exampleNote = Note(id: UUID(), name: "Test Note", body: "This is a test text", createdAt: Date())
        
        return NavigationStack {
            NoteDetailView(note: exampleNote)
        }
        .modelContainer(container)
    } catch {
        return Text("Error in Preview: \(error.localizedDescription)")
    }
}
