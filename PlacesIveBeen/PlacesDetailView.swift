//
//  PlacesDetailView.swift
//  PlacesIveBeen
//
//  Created by Luke Sutton on 3/23/26.
//

import SwiftUI
import SwiftData

struct DetailView: View {
    @State var place: Place //when not set equal to something, I am passing data from the parent view
    @State private var city = ""
    @State private var country = ""
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(alignment: .leading){
            Text("City")
                .bold()
            TextField("city", text: $city)
                .textFieldStyle(.roundedBorder)
                .padding(.bottom)
            
            Text("Country")
                .bold()
            TextField("country", text: $country)
                .textFieldStyle(.roundedBorder)
                .padding(.bottom)

            
            Spacer()
        }
        .font(.title)
        .padding(.horizontal)
        .onAppear {
            city = place.city
            country = place.country
        }
        .navigationBarBackButtonHidden() // to get rid of chevron button next to x at top
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button(role: .cancel) {
                    dismiss()
                }
            }
            
            ToolbarItem(placement: .confirmationAction) {
                Button(role: .confirm) {
                    //Update the data and save it; if you hit check (save) it will save local things
                    place.city = city
                    place.country = country
                    modelContext.insert(place) //how to save
                    //this forces data to save in the simulator
                    guard let _ = try? modelContext.save() else {
                        print("😡ERROR: Save on DetailView did not work.")
                        return
                    }
                    dismiss()
                }
            } // to save
        }
        
    }
}

#Preview {
    // have to add this to see x and toolbar at top
    NavigationStack{
        DetailView(place: Place(city: "San Juan", country: "Puerto Rico"))
    }
    
}
