//
//  ContentView.swift
//  NewLegumes
//
//  Created by Regis Dehandschoewercker on 10/11/2025.
//
import SwiftData
import SwiftUI

struct ContentView: View {
	@Query var variety : [VarietyModel]
    var body: some View {
       NavigationStack {
		   List {
			   ForEach(variety) { specy in
				   NavigationLink(value : specy) {
					   Text(specy.name)
					   
				   }
				}
			}
		   .navigationTitle("Variétés")
		   .navigationDestination(for: VarietyModel.self) {
			   specy in
			   Text(specy.name)
			   
		   }
		}
	}
}



#Preview {
    ContentView()
}
