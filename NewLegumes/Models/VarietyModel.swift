//
//  VarietyModel.swift
//  NewLegumes
//
//  Created by Regis Dehandschoewercker on 10/11/2025.
//

import Foundation
import SwiftData

@Model
class VarietyModel {
	var name : String
	var opinion: String
	var legume : LegumeModel?

	init(name: String, opinion: String, legume: LegumeModel? = nil) {
		self.name = name
		self.opinion = opinion
		self.legume = legume
	}
	
	
	
}
