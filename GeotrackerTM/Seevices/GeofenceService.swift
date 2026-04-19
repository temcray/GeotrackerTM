//
//  GeofenceService.swift
//  GeotrackerTM
//
//  Created by Tatiana6mo on 4/18/26.
//

import Foundation
import CoreLocation
import Combine

class GeofenceService: NSObject, ObservableObject, CLLocationManagerDelegate{
    
    @Published var statusText: String = "Not Started"
    @Published var lastEventText: String = "No Event yet"
    
    private let manger = CLLocationManager()
    
    override init() {
        super.init()
        
        manger.delegate = self
    }
    
    
    // Step 1 - Ask for permission - plist flie
    func requestPermission(){
        manger.requestAlwaysAuthorization()
    }
    
    // Step 2 - Start Geofencing
    func startGeofence(center:CLLocationCoordinate2D, radius:CLLocationDistance, id:String){
        
        // Step 2.1 is the sensor available
        guard CLLocationManager.isMonitoringAvailable(for: CLCircularRegion.self) else {
            statusText = "Geofencing not available"
            return
        }
        
        // Mark: LOGIC OPERATORS
        // AND OPERATOR && -> BOTH VALUES HAVE TO BE MET TO BE TRUE (TRUE,FALSE OR NIL)
        //OR 0perator || -> 
        
        //Step 2.2 create the region to be observed
        let region = CLCircularRegion(center: center, radius: radius, identifier: id)
        
        //Step 2.3 set notification when exit and enter
        region.notifyOnEntry = true
        region.notifyOnExit = true
        
        // Step 2.4 Tell the manager to start listening for events
        manger.startMonitoring(for: region)
        
        //Step 2.5 Notify the user
        statusText = "Monitoring region named: \(id)"
        
        
    }
    
    func stopGeofence(id:String){
        for region in manger.monitoredRegions{
            if region.identifier == id{
                manger.stopMonitoring(for: region)
                statusText = "Stopped monitoring region named: \(id)"
            }
            
        }
    }
    
    //Delegate methods
    func locationManager(_ manager: CLLocationManager, didStartMonitoringFor region: CLRegion) {
        lastEventText = "Started monitoring \(region.identifier)"
        
    }
    
    func locationManager(_ manager: CLLocationManager, didEnterRegion region: CLRegion) {
        lastEventText = "Entered region \(region.identifier)"
    }
    
    func locationManager(_ manager: CLLocationManager, didExitRegion region: CLRegion) {
        lastEventText = "Exited region \(region.identifier)"
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        print("Error: \(error)")
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .notDetermined: statusText = "Permission needed"
        case .restricted: statusText = "Restricted"
        case .denied: statusText = "Denied"
        case .authorizedWhenInUse: statusText = "Only When In Use"
        case .authorizedAlways: statusText = "Always"
        default : statusText = "Unknown status"
        }
    }
}
