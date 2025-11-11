//
//  ContentView.swift
//  NewLegumes
//
//  Created by Regis Dehandschoewercker on 10/11/2025.
//
import SwiftData
import SwiftUI

struct ContentView: View {
	@Environment(\.modelContext) var modelContext
	@State private var path = NavigationPath()
	@State private var sortOrder = [SortDescriptor(\VarietyModel.name)]
	@State private var searchText = ""
    var body: some View {
		NavigationStack(path : $path){
			VarietiesView(searchString: searchText,sortOrder: sortOrder)
		   .navigationTitle("Variétés")
		   .navigationDestination(for: VarietyModel.self) {
			   variety in
			   EditVarietyView(variety: variety,navigationPath: $path)
		   }
			
		   .toolbar {
			   Menu("Sort",systemImage: "arrow.up.arrow.down") {
				 Picker("sort",selection: $sortOrder) {
					   Text("Variétés A-Z")
						 .tag([SortDescriptor(\VarietyModel.name)])
					   Text("Variétés Z-A")
						 .tag([SortDescriptor(\VarietyModel.name,order: .reverse)])
				   }
			   }
			   Button("Add variety", systemImage: "plus", action: addVariety)
			   
		   }
		   .searchable(text: $searchText)
		}
	}
	func addVariety() {
		let variety = VarietyModel( name: "",opinion: "")
		modelContext.insert(variety)
		path.append(variety)
	}
	
	
	
	
}



#Preview {
    ContentView()
}
