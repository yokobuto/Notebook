//
//  ContentView.swift
//  Notebook
//
//  Created by Jörg Klausewitz on 29.12.25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) var context
    @Query(sort: \Note.createdAt, order: .reverse) var allNotes: [Note]
    @State private var isSheetVisible = false
    
    var body: some View {
        NavigationStack {
            
            ZStack(alignment: .bottomTrailing) {
                
                List {
                    ForEach(allNotes) { note in
                        NavigationLink(value: note) {
                            Text(note.name)
                        }
                    }
                    .onDelete(perform: removeNotes)
                }
                
              
                Button {
                    isSheetVisible.toggle()
                } label: {
                    ZStack {
                        Circle()
                            .fill(.yellow)
                            .frame(width: 50)
                            .shadow(radius: 4)
                        Image(systemName: "plus")
                            .foregroundStyle(.white)
                            .font(.largeTitle)
                    }
                }
                .padding()
            }
           
            .navigationTitle("Notes")
            .navigationDestination(for: Note.self) { note in
                NoteDetailView(note: note)
            }
            .sheet(isPresented: $isSheetVisible) {
                AddNewNoteView()
            }
        }
    }
    
    private func removeNotes(at indexSet: IndexSet) {
        for index in indexSet {
            context.delete(allNotes[index])
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Note.self, inMemory: true)
}
