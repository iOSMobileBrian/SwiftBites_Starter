//
//  RecipeContainer.swift
//  SwiftBites
//
//  Created by Brian Surface on 12/27/26.
//

import Foundation
import SwiftData
import UIKit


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
        
        if isEmpty(context: container.mainContext) {
            insertMockData(into: container.mainContext)
        }
        return container
    }
    
    static func insertMockData(into context: ModelContext) {
        let ingredientNames = [
            "Pizza Dough", "Tomato Sauce", "Mozzarella Cheese", "Fresh Basil Leaves",
            "Extra Virgin Olive Oil", "Salt", "Chickpeas", "Tahini", "Lemon Juice", "Garlic",
            "Cumin", "Water", "Paprika", "Parsley", "Spaghetti", "Eggs", "Parmesan Cheese",
            "Pancetta", "Black Pepper", "Dried Chickpeas", "Onions", "Cilantro", "Coriander",
            "Baking Powder", "Chicken Thighs", "Yogurt", "Cardamom", "Cinnamon", "Turmeric"
        ]
        var ingredients: [String: Ingredient] = [:]
        for name in ingredientNames {
            let ingredient = Ingredient(name: name)
            ingredients[name] = ingredient
            context.insert(ingredient)
        }
        
        func item(_ name: String, _ quantity: String) -> RecipeIngredient {
            RecipeIngredient(ingredient: ingredients[name] ?? Ingredient(name: name), quantity: quantity)
        }
        
        let italian = Category(name: "Italian")
        let middleEastern = Category(name: "Middle Eastern")
        context.insert(italian)
        context.insert(middleEastern)
        
        let recipes = [
            Recipe(
                name: "Classic Margherita Pizza",
                summary: "A simple yet delicious pizza with tomato, mozzarella, basil, and olive oil.",
                category: italian,
                serving: 4,
                time: 50,
                ingredients: [
                    item("Pizza Dough", "1 ball"),
                    item("Tomato Sauce", "1/2 cup"),
                    item("Mozzarella Cheese", "1 cup, shredded"),
                    item("Fresh Basil Leaves", "A handful"),
                    item("Extra Virgin Olive Oil", "2 tablespoons"),
                    item("Salt", "Pinch"),
                ],
                instructions: "Preheat oven, roll out dough, apply sauce, add cheese and basil, bake for 20 minutes.",
                imageData: UIImage(named: "margherita")?.pngData()
            ),
            Recipe(
                name: "Spaghetti Carbonara",
                summary: "A classic Italian pasta dish made with eggs, cheese, pancetta, and pepper.",
                category: italian,
                serving: 4,
                time: 30,
                ingredients: [
                    item("Spaghetti", "400g"),
                    item("Eggs", "4"),
                    item("Parmesan Cheese", "1 cup, grated"),
                    item("Pancetta", "200g, diced"),
                    item("Black Pepper", "To taste"),
                ],
                instructions: "Cook spaghetti. Fry pancetta until crisp. Whisk eggs and Parmesan, add to pasta with pancetta, and season with black pepper.",
                imageData: UIImage(named: "spaghettiCarbonara")?.pngData()
            ),
            Recipe(
                name: "Classic Hummus",
                summary: "A creamy and flavorful Middle Eastern dip made from chickpeas, tahini, and spices.",
                category: middleEastern,
                serving: 6,
                time: 10,
                ingredients: [
                    item("Chickpeas", "1 can (15 oz)"),
                    item("Tahini", "1/4 cup"),
                    item("Lemon Juice", "3 tablespoons"),
                    item("Garlic", "1 clove, minced"),
                    item("Extra Virgin Olive Oil", "2 tablespoons"),
                    item("Cumin", "1/2 teaspoon"),
                    item("Salt", "To taste"),
                    item("Water", "2-3 tablespoons"),
                    item("Paprika", "For garnish"),
                    item("Parsley", "For garnish"),
                ],
                instructions: "Blend chickpeas, tahini, lemon juice, garlic, and spices. Adjust consistency with water. Garnish with olive oil, paprika, and parsley.",
                imageData: UIImage(named: "hummus")?.pngData()
            ),
            Recipe(
                name: "Classic Falafel",
                summary: "A traditional Middle Eastern dish of spiced, fried chickpea balls, often served in pita bread.",
                category: middleEastern,
                serving: 4,
                time: 60,
                ingredients: [
                    item("Dried Chickpeas", "1 cup"),
                    item("Onions", "1 medium, chopped"),
                    item("Garlic", "3 cloves, minced"),
                    item("Cilantro", "1/2 cup, chopped"),
                    item("Parsley", "1/2 cup, chopped"),
                    item("Cumin", "1 tsp"),
                    item("Coriander", "1 tsp"),
                    item("Salt", "1 tsp"),
                    item("Baking Powder", "1/2 tsp"),
                ],
                instructions: "Soak chickpeas overnight. Blend with onions, garlic, herbs, and spices. Form into balls, add baking powder, and fry until golden.",
                imageData: UIImage(named: "falafel")?.pngData()
            ),
            Recipe(
                name: "Chicken Shawarma",
                summary: "A popular Middle Eastern dish featuring marinated chicken, slow-roasted to perfection.",
                category: middleEastern,
                serving: 4,
                time: 120,
                ingredients: [
                    item("Chicken Thighs", "1 kg, boneless"),
                    item("Yogurt", "1 cup"),
                    item("Garlic", "3 cloves, minced"),
                    item("Lemon Juice", "3 tablespoons"),
                    item("Cumin", "1 tsp"),
                    item("Coriander", "1 tsp"),
                    item("Cardamom", "1/2 tsp"),
                    item("Cinnamon", "1/2 tsp"),
                    item("Turmeric", "1/2 tsp"),
                    item("Salt", "To taste"),
                    item("Black Pepper", "To taste"),
                    item("Extra Virgin Olive Oil", "2 tablespoons"),
                ],
                instructions: "Marinate chicken with yogurt, spices, garlic, lemon juice, and olive oil. Roast until cooked. Serve with pita and sauces.",
                imageData: UIImage(named: "chickenShawarma")?.pngData()
            ),
        ]
        
        for recipe in recipes {
            context.insert(recipe)
        }
        
        try? context.save()
    }

    
    static func isEmpty(context: ModelContext) -> Bool {
        var descriptor = FetchDescriptor<Recipe>()
        descriptor.fetchLimit = 1
        let count = (try? context.fetchCount(descriptor)) ?? 0
        return count == 0
    }
}
