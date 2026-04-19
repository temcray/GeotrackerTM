//
//  GeofenceModel.swift
//  GeotrackerTM
//
//  Created by Tatiana6mo on 4/18/26.
//

import Foundation

struct GeofenceModel: Identifiable{
    let id: UUID
    let date: Date
    let message: String
    
    
    init(id: UUID = UUID(), date: Date = Date(), message: String) {
        self.id = id
        self.date = date
        self.message = message
    }
    
}
