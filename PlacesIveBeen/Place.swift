//
//  Place.swift
//  PlacesIveBeen
//
//  Created by Luke Sutton on 3/23/26.
//

import Foundation
import SwiftData

@Model

class Place {
    var city: String
    var country: String
    
    init(city: String, country: String) { //has the option to exlcude notes and this will create an empty string for notes
        self.city = city
        self.country = country
    }
    
    convenience init() {
        self.init(city: "", country: "")
    }
}

extension Place {
    @MainActor
    
    static var preview: ModelContainer {
        let container = try! ModelContainer(for: Place.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        
        //data
        container.mainContext.insert(Place(city:"Chicago", country: "USA"))
        container.mainContext.insert(Place(city:"Dublin", country: "Ireland"))
        container.mainContext.insert(Place(city:"Amsterdam", country: "Netherlands"))
        container.mainContext.insert(Place(city:"Punta Cana", country: "Dominican Republic"))

        return container
    }
}

