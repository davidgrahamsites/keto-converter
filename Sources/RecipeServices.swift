import Foundation

class RecipeParser {
    static let shared = RecipeParser()
    
    func parse(text: String) -> (ingredients: [RecipeIngredient], instructions: [String]) {
        let lines = text.components(separatedBy: .newlines).filter { !$0.isEmpty }
        var ingredients: [RecipeIngredient] = []
        var instructions: [String] = []
        
        // Simple heuristic: Lines starting with numbers/fractions are ingredients, others are instructions
        // This is "Smartish" - user will likely edit.
        let ingredientPattern = "^[0-9¼½¾⅛]+"
        
        for line in lines {
            let trimmed = line.trimmingCharacters(in: .whitespacesAndNewlines)
            if trimmed.range(of: ingredientPattern, options: .regularExpression) != nil {
                ingredients.append(parseIngredientLine(trimmed))
            } else {
                instructions.append(trimmed)
            }
        }
        
        return (ingredients, instructions)
    }
    
    private func parseIngredientLine(_ line: String) -> RecipeIngredient {
        // "2 cups flour" -> 2.0, cups, flour
        // Very basic regex for MVP. 
        // Improvement: Use NSLinguisticTagger or robust regex library later.
        
        let components = line.components(separatedBy: " ")
        if let first = components.first, let amount = Double(first) {
            let unit = components.count > 1 ? components[1] : ""
            let name = components.dropFirst(2).joined(separator: " ")
            return RecipeIngredient(rawLine: line, amount: amount, unit: unit, name: name, isLowCarb: true) // Default true, check later
        }
        
        // Loophole for "1/2 cup"
        if let first = components.first, first.contains("/") {
             let fractionParts = first.components(separatedBy: "/")
            if fractionParts.count == 2, let num = Double(fractionParts[0]), let den = Double(fractionParts[1]) {
                 let amount = num / den
                 let unit = components.count > 1 ? components[1] : ""
                 let name = components.dropFirst(2).joined(separator: " ")
                return RecipeIngredient(rawLine: line, amount: amount, unit: unit, name: name, isLowCarb: true)
            }
        }
        
        return RecipeIngredient(rawLine: line, amount: 0, unit: "", name: line, isLowCarb: true)
    }
}

class SubstitutionEngine {
    static let shared = SubstitutionEngine()
    
    // Quick Dictionary for lookup - in real app, use the Store or DB
    let commonSwaps: [String: (String, Double)] = [
        "flour": ("Almond Flour", 1.0),
        "wheat flour": ("Almond Flour", 1.0),
        "all-purpose flour": ("Almond Flour", 1.0),
        "sugar": ("Erythritol", 1.0),
        "brown sugar": ("Brown Erythritol", 1.0),
        "rice": ("Cauliflower Rice", 1.0),
        "pasta": ("Zucchini Noodles", 1.0),
        "spaghetti": ("Zucchini Noodles", 1.0),
        "potato": ("Cauliflower", 1.0),
        "potatoes": ("Cauliflower", 1.0),
        "milk": ("Almond Milk", 1.0),
    ]
    
    func applySubstitutions(to ingredients: [RecipeIngredient]) -> [RecipeIngredient] {
        var newIngredients = ingredients
        
        for (index, ing) in newIngredients.enumerated() {
            let lowerName = ing.name.lowercased()
            
            // Naive contains check
            for (key, val) in commonSwaps {
                if lowerName.contains(key) {
                    newIngredients[index].isLowCarb = false // Original was NOT low carb
                    newIngredients[index].substitutionName = val.0
                    newIngredients[index].substitutionNotes = "Swapped for Keto"
                    // If we had ratio logic, we'd apply it here:
                    // newIngredients[index].amount = ing.amount * val.1 
                    break
                }
            }
        }
        return newIngredients
    }
}
