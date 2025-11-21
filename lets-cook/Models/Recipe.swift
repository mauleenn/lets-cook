//
//  Recipe.swift
//  lets-cook
//
//  Created by Mauleen Ndlovu on 11/12/25.
//

import Foundation

struct Recipe: Identifiable, Codable {
    var id = UUID()
    var name: String
    var ingredients: String
    var instructions: String
}
