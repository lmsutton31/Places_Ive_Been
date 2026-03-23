//
//  PlacesListView.swift
//  PlacesIveBeen
//
//  Created by Luke Sutton on 3/23/26.
//

import SwiftUI
import SwiftData

struct PlacesListView: View {
    @Query var places: [Place]
    @State private var sheetIsPresented = false
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        NavigationStack{
            //            List (places)  { place in     // this also works instead of using ForEach
            //
            //                    NavigationLink {
            //                        DetailView(place: place)
            //                    } label: {
            //                        VStack(alignment: .leading) {
            //                            Text(place.city)
            //                                .font(.title)
            //                            Text(place.country)
            //                                .font(.title2)
            //                                .foregroundStyle(.secondary)
            //                        }
            //                    }
            //                    .swipeActions {
            //                        Button("", systemImage: "trash", role: .destructive) {
            //                            modelContext.delete(place)
            //                            guard let _ = try? modelContext.save() else {
            //                                print("ERROR: Could not delete with swipe.")
            //                                return
            //
            //                        }
            //                    }
            //                }
            //            }
            List {
                ForEach(places) { place in

                    NavigationLink {
                        DetailView(place: place)
                    } label: {
                        VStack(alignment: .leading) {
                            Text(place.city)
                                .font(.title)
                            Text(place.country)
                                .font(.title2)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .swipeActions {
                        Button("Delete", systemImage: "trash", role: .destructive) {
                            modelContext.delete(place)
                            guard let _ = try? modelContext.save() else {
                                print("ERROR: Could not delete with swipe.")
                                return
                            }
                        }
                    }
                }
            }

            .listStyle(.plain)
            .navigationTitle("Places I've Been:")
            .toolbar { //must be inside the navigation stack
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", systemImage: "plus"){
                        sheetIsPresented.toggle()
                    }
                }
            }
        }
        .sheet(isPresented: $sheetIsPresented) {
            NavigationStack {
                DetailView(place: Place())
            }
        }
    }
}

#Preview {
    PlacesListView()
        .modelContainer(Place.preview)
}
