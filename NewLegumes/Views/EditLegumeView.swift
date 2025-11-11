//
//  EditLegumeView.swift
//  NewLegumes
//
//  Created by Regis Dehandschoewercker on 11/11/2025.
//

import SwiftUI

struct EditLegumeView: View {
	@Bindable var legume: LegumeModel
	var body: some View {
		
		Form {
			Section {
				TextField("Nom", text: $legume.name)
					.textContentType(.name)
				TextField("Famille", text: $legume.family)
					.textContentType(.name)
			}
			Section ("Besoins") {
				TextField("Azote" , value : $legume.nitrogenNeeded , format : .number)
				TextField("Phosphore" , value : $legume.phosphorusNeeded , format : .number)
				TextField("Potassium" , value : $legume.potassiumNeeded , format : .number)
			}
		}
		.navigationTitle("Editer un légume")
		.navigationBarTitleDisplayMode(.inline)	
	}
}

#Preview {
   // EditLegumeView()
}
