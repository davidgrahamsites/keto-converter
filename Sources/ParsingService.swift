import Foundation

class ParsingService {
    static let shared = ParsingService()
    
    // Round 1: Improved Parsing with specific unit detection
    private let units = Set(["cup", "cups", "tbsp", "tsp", "teaspoon", "tablespoon", "oz", "ounce", "g", "gram", "lb", "pound", "ml", "l", "liter", "pinch", "dash", "clove", "slice"])
    
    func parseLine(_ text: String) -> RecipeIngredient {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty { return RecipeIngredient(rawLine: text) }
        
        // 1. Tagger approach for Noun/Verb extraction could work, but strict position logic is often safer for recipes 
        // which follow [QTY] [UNIT] [ITEM] pattern 90% of the time.
        
        // Detect Numbers / Fractions
        // Regex for: "1 1/2", "1.5", "1/2", "1"
        let numberPattern = #"^(\d+\s+\d+/\d+|\d+/\d+|\d+(\.\d+)?)"#
        
        var amount: Double = 0.0
        var unit: String = ""
        var name: String = trimmed
        
        // Extract Amount
        if let range = trimmed.range(of: numberPattern, options: .regularExpression) {
            let numberString = String(trimmed[range])
            amount = parseQuantity(numberString)
            
            // Advance past the number
            let remainder = String(trimmed[range.upperBound...]).trimmingCharacters(in: .whitespaces)
            
            // Extract Unit
            // Check the first word of remainder
            let components = remainder.components(separatedBy: .whitespaces)
            if let first = components.first, isUnit(first) {
                unit = first
                name = components.dropFirst().joined(separator: " ")
            } else {
                // No unit (e.g. "2 eggs")
                name = remainder
            }
        } else {
            // Check for number words? "One apple" -> Not for MVP unless requested.
            // Assumption: Ingredient line usually starts with number. 
            // If not, it might be "Salt to taste" -> Amount 0.
        }
        
        return RecipeIngredient(rawLine: text, amount: amount, unit: unit, name: name, isLowCarb: true) // Default true, let ChemistryEngine flip it
    }
    
    private func parseQuantity(_ q: String) -> Double {
        // Handle "1 1/2"
        let parts = q.components(separatedBy: .whitespaces)
        var total = 0.0
        
        for part in parts {
            if part.contains("/") {
                let frac = part.components(separatedBy: "/")
                if frac.count == 2, let n = Double(frac[0]), let d = Double(frac[1]) {
                    total += (n/d)
                }
            } else {
                total += Double(part) ?? 0.0
            }
        }
        return total
    }
    
    private func isUnit(_ str: String) -> Bool {
        // simple normalization: "cups" -> "cup"
        // quick dumb check
        let lower = str.lowercased().replacingOccurrences(of: ".", with: "").replacingOccurrences(of: "s", with: "") // heuristic
        // Proper way: Loop through known keys
        for u in units {
            if u.hasPrefix(lower) { return true }
        }
        return false
    }
}
