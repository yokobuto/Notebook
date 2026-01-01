//
//  AddNewNoteView.swift
//  Notebook
//
//  Created by Jörg Klausewitz on 30.12.25.
//

import SwiftUI
import SwiftData

struct AddNewNoteView: View {
    
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var context
    
    @State var note: Note = Note(id: UUID(), name: "", body: "", createdAt: Date())
    
    var isFormValid: Bool{
        let nameValid = !note.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        let bodyValid = !note.body.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        return nameValid && bodyValid
    }
    
    var body: some View {
        
        NavigationStack{
            
            Form{
                TextField("Name", text: $note.name)
                
                TextEditor(text: $note.body)
                    .padding(.vertical)
                    .frame(minHeight: 200)
            }
            .toolbar{
                
                
                ToolbarItem(placement: .confirmationAction){
                    Button("Speichern"){
                        context.insert(note)
                        dismiss()
                    }.disabled(!isFormValid)
                }
                
                ToolbarItem(placement: .cancellationAction){
                    Button("Abbrechen"){
                        dismiss()
                    }
                }
                
            }
            
        }
       
        
    }
}

#Preview {
    AddNewNoteView(note: Note(id: UUID(), name: "Test", body: "Test", createdAt: Date()))
}
