//
//  Legumes.swift
//  NewLegumes
//
//  Created by Regis Dehandschoewercker on 11/11/2025.
//

import Foundation
import SwiftData

@Model
class LegumeModel{
	var name: String
	var family: String
	var nitrogenNeeded : Int
	var phosphorusNeeded : Int
	var potassiumNeeded : Int
	var varieties = [VarietyModel]()
	
	init(name: String, family: String, nitrogenNeeded: Int, phosphorusNeeded: Int, potassiumNeeded: Int) {
		self.name = name
		self.family = family
		self.nitrogenNeeded = nitrogenNeeded
		self.phosphorusNeeded = phosphorusNeeded
		self.potassiumNeeded = potassiumNeeded
		
	}
	
}
