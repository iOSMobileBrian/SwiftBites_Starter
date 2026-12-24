//
//  Category.swift
//  SwiftBites
//
//  Created by Brian Surface on 12/24/26.
//

import Foundation
import SwiftData

@Model
final class Category: Identifiable, Hashable {
    var id: UUID
    var name: String
    var recipes: [Recipe]

    init(id: UUID = UUID(), name: String = "", recipes: [Recipe] = []) {
      self.id = id
      self.name = name
      self.recipes = recipes
    }
}
