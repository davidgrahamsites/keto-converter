import SwiftData
import Foundation

@Model
final class Recipe {
    var id: UUID
    var title: String
    var originalText: String
    var ingredients: [RecipeIngredient]
    var instructions: [String]
    var servings: Int
    var isKetoConverted: Bool
    var createdAt: Date
    
    init(title: String = "New Recipe", originalText: String = "", ingredients: [RecipeIngredient] = [], instructions: [String] = [], servings: Int = 4) {
        self.id = UUID()
        self.title = title
        self.originalText = originalText
        self.ingredients = ingredients
        self.instructions = instructions
        self.servings = servings
        self.isKetoConverted = false
        self.createdAt = Date()
    }
}

@Model
final class RecipeIngredient {
    var id: UUID
    var rawLine: String
    var amount: Double
    var unit: String
    var name: String
    var isLowCarb: Bool
    var substitutionName: String?
    var substitutionNotes: String?
    var originalAmount: Double? // For tracking during scaling
    
    init(rawLine: String, amount: Double = 0, unit: String = "", name: String = "", isLowCarb: Bool = true) {
        self.id = UUID()
        self.rawLine = rawLine
        self.amount = amount
        self.unit = unit
        self.name = name
        self.isLowCarb = isLowCarb
        self.originalAmount = amount
    }
}
