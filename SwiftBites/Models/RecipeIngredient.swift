//
//  RecipeIngredient.swift
//  SwiftBites
//
//  Created by Brian Surface on 12/24/26.
//

import Foundation
import SwiftData

@Model
final class RecipeIngredient: Identifiable, Hashable, Codable {
    var id: UUID
    var ingredient: Ingredient
    var quantity: String

    init(id: UUID = UUID(), ingredient: Ingredient = Ingredient(), quantity: String = "") {
      self.id = id
      self.ingredient = ingredient
      self.quantity = quantity
    }

    
    enum CodingKeys: String, CodingKey {
        case id
        case ingredient
        case quantity
    }

    convenience init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let id = try container.decode(UUID.self, forKey: .id)
        let ingredient = try container.decode(Ingredient.self, forKey: .ingredient)
        let quantity = try container.decode(String.self, forKey: .quantity)
        self.init(id: id, ingredient: ingredient, quantity: quantity)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(ingredient, forKey: .ingredient)
        try container.encode(quantity, forKey: .quantity)
    }
}
