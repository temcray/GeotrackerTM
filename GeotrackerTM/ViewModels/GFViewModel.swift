//
//  GFViewModel.swift
//  GeotrackerTM
//
//  Created by Tatiana6mo on 4/18/26.
//

import Foundation
import Combine
import CoreLocation

class GFViewModel: ObservableObject {
    
    @Published var statusText: String = "Not started"
    @Published var lastEventText: String = "No events"
    @Published var Events: [GeofenceModel] = []
    
    private let service: GeofenceService
    
    var cancellables = Set<AnyCancellable>() //<--- Stopping mid update
    
    //DEPENDENCY INJECTION
    //GEOFENCEServicePublic <- ALL THE EVENTS
    
    
    init(service: GeofenceService = GeofenceService()) {
        self.service = service
        bindService()
        
    }
    
    // BINDSERVICE
    func bindService() {
        service.$statusText
            .receive(on: DispatchQueue.main)
            .assign(to: &$statusText)
        
        service.$lastEventText
            .receive(on: DispatchQueue.main)
            .sink {
                [weak self] text in
                guard let self else {return}
                
                self.lastEventText = text
                
                if text != "No events" {
                    self.Events.insert(GeofenceModel(message:text), at:0)
                }
                
                
                
            
                
            }.store(in: &cancellables)
        
        
    }
    
    func stopGeofences() {
        service.stopGeofence(id: "Demoregion")
    }
    
    func startGeofences() {
        let center: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 37.7850, longitude: -122.4167)
        let region: CLLocationDistance = 200
        
        service.startGeofence(center: center, radius: region, id: "Demoregion")
    }
    
    func requestAuth(){
        service.requestPermission()
    }
    
    func clearLogs(){
        Events.removeAll()
    }
}


