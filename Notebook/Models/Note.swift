//
//  Note.swift
//  Notebook
//
//  Created by Jörg Klausewitz on 29.12.25.
//

import Foundation
import SwiftData


@Model
class Note: Identifiable, Hashable{
    
    @Attribute(.unique) var id: UUID
    var name: String
    var body: String
    var createdAt: Date
    
    init(id: UUID, name: String, body: String, createdAt: Date) {
        
        self.id = id
        self.name = name
        self.body = body
        self.createdAt = createdAt
        
    }
    
}


