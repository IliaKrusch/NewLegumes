//
//  EditVarietyView.swift
//  NewLegumes
//
//  Created by Regis Dehandschoewercker on 10/11/2025.
//
import SwiftData
import SwiftUI

struct EditVarietyView: View {
	@Environment(\.modelContext) var modelContext
	@Environment(\.dismiss) private var dismiss
	@Bindable var variety : VarietyModel
	@Binding var navigationPath : NavigationPath
	@Query(sort: [
		SortDescriptor(\LegumeModel.name),
		SortDescriptor(\LegumeModel.family)
	]) var legumes: [LegumeModel]
	var body: some View {
		NavigationView {
			List {
				Section {
					TextField("Variété", text: $variety.name)
						.textContentType(.name)
				}
				Section ("Legume"){
					Picker("Legume", selection: $variety.legume) {
						Text("Légume inconnu")
						if legumes.isEmpty == false {
							Divider()
							ForEach(legumes) { legume in
								Text(legume.name)
							}
						}
						}
					Button("Ajouter un légume",action : AddLegume)
					}
				Section {
									TextField("Opinion", text: $variety.opinion,axis:.vertical)
														.textContentType(.name)
													
								}
				
				}
			.navigationTitle("Editer une variété")
			.navigationBarTitleDisplayMode(.inline)
			.navigationDestination(for: LegumeModel.self) { legume in
				EditLegumeView(legume: legume)
				
			}
				
				
			
		}
	

		.toolbar {
			ToolbarItem(placement: .topBarLeading) {
				Button("Annuler") {
					
						dismiss()
				}
			}
			ToolbarItem(placement: .topBarTrailing) {
				Button("Sauvegarder") {
					//					if let imageData = temporaryImage {
					//
					//						legume.photo = imageData
					//					}
					//
					//
					//					dismiss()
					
				}
			}
		}
	}
	func AddLegume(){
		let legume = LegumeModel(name: "", family: "", nitrogenNeeded: 0, phosphorusNeeded: 0, potassiumNeeded: 0)
		modelContext.insert(legume)
		navigationPath.append(legume)
		
	}
	
}

//#Preview {
//    EditVarietyView()
//}
