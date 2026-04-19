//
//  MainView.swift
//  GeotrackerTM
//
//  Created by Tatiana6mo on 4/18/26.
//

import SwiftUI

struct MainView: View {
    
    @StateObject private var vm = GFViewModel()
    var body: some View {
        
        VStack(spacing:12){
            Text("Geofence Reminder").font(.title2).bold()
            
            Text(vm.lastEventText)
            Text(vm.statusText).font(.footnote)
            
            HStack{
                Button("Request Permission"){vm.requestAuth()}.buttonStyle(.bordered)
                Button("Start"){vm.startGeofences()}.buttonStyle(.borderedProminent)
                Button("Stop"){vm.stopGeofences()}.buttonStyle(.bordered).foregroundStyle(.red)
            }
            
            Button("Clear LOGS"){vm.clearLogs()}
            
            List(vm.Events){event in
                VStack(alignment: .leading){
                    Text(event.message)
                    Text(event.date.formatted(date: .abbreviated, time: .shortened))
                }
            }.padding()
        }
        
    }
}


#Preview {
    MainView()
}
