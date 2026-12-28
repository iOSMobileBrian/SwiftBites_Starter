//
//  RecipeContainer.swift
//  SwiftBites
//
//  Created by Brian Surface on 12/27/26.
//

import Foundation
import SwiftData


enum DataError: LocalizedError {
    case ingredientExists
    case categoryExists
    case recipeExists

    var errorDescription: String? {
        switch self {
        case .ingredientExists:
            return "Ingredient with the same name exists"
        case .categoryExists:
            return "Category with the same name exists"
        case .recipeExists:
            return "Recipe with the same name exists"
        }
    }
}

class RecipeContainer {
    
    @MainActor
    static func create() -> ModelContainer {
        let schema = Schema([Recipe.self, Ingredient.self, RecipeIngredient.self, Category.self])
        let configuration = ModelConfiguration()
        
        let container = try! ModelContainer(for: schema, configurations: configuration)
        return container
    }
}
