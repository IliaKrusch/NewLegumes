//
//  NewLegumesApp.swift
//  NewLegumes
//
//  Created by Regis Dehandschoewercker on 10/11/2025.
//

import SwiftData
import SwiftUI

@main
struct NewLegumesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
		.modelContainer(for: VarietyModel.self)
    }
}
