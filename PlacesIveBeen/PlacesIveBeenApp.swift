//
//  PlacesIveBeenApp.swift
//  PlacesIveBeen
//
//  Created by Luke Sutton on 3/23/26.
//

import SwiftUI
import SwiftData

@main
struct PlacesIveBeenApp: App {
    var body: some Scene {
        WindowGroup {
            PlacesListView()
                .modelContainer(for: Place.self)
        }
        
        
    }
    //will allow us to find where our simulator data is saved on our mac
    init(){
        print(URL.applicationSupportDirectory.path(percentEncoded: false))
    }
}
