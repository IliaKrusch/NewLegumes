//
//  VarietiesView.swift
//  NewLegumes
//
//  Created by Regis Dehandschoewercker on 10/11/2025.
//

import SwiftUI
import SwiftData

struct VarietiesView: View {
	@Environment(\.modelContext) var modelContext
	@Query var varieties : [VarietyModel]
    var body: some View {
		List {
			ForEach(varieties) { variety in
				NavigationLink(value : variety) {
					Text(variety.name)
					
				}
			 }
			.onDelete(perform: deleteVariety)
		 }
    }
	init(searchString: String = "",sortOrder: [SortDescriptor<VarietyModel>] = []) {
		_varieties = Query(filter : #Predicate {
			variety in
			if searchString.isEmpty {
				true
			} else {
				variety.name.localizedStandardContains(searchString)
	//			|| variety.legume.name.localizedStandardContains(searchString)
				|| variety.opinion.localizedStandardContains(searchString)
				}
		},sort: sortOrder)
		
	}
	func deleteVariety(at offsets: IndexSet) {
		for offset in offsets {
			let variety = varieties[offset]
			modelContext.delete(variety)
		}
	}
}

#Preview {
//    VarietiesView()
}
