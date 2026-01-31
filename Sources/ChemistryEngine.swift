import Foundation

// MARK: - Substitution Chemistry Models

enum SubstitutionType: String, Codable {
    case direct // 1:1 swap
    case moistureAbsorbing // Needs extra liquid
    case sweetnessAdjustment // Needs ratio tweak
    case textureModifier // Needs binding agent (gum/egg)
}

struct SubstitutionRule {
    let id: UUID = UUID()
    let targetIngredient: String
    let substituteName: String
    let ratio: Double // 1.0 = equal weight/vol
    let type: SubstitutionType
    let warning: String?
    let adjustmentRule: ((Double) -> String)? // Returns description of adjustment needed e.g. "Add 1 egg"
}

class ChemistryEngine {
    static let shared = ChemistryEngine()
    
    private var rules: [SubstitutionRule] = []
    
    init() {
        setupRules()
    }
    
    private func setupRules() {
        // Round 3: Substitution Chemistry Rules
        rules = [
            // FLOURS
            SubstitutionRule(
                targetIngredient: "flour",
                substituteName: "Almond Flour",
                ratio: 1.0,
                type: .direct,
                warning: "Texture will be denser. Great for cookies.",
                adjustmentRule: nil
            ),
            SubstitutionRule(
                targetIngredient: "wheat flour",
                substituteName: "Coconut Flour",
                ratio: 0.25, // 1/4 cup coconut for 1 cup wheat
                type: .moistureAbsorbing,
                warning: "Highly absorbent!",
                adjustmentRule: { amount in
                    // Logic: for every 1 unit of original flour (which becomes 0.25 coconut), add liquids.
                    // Rough rule: +1 egg per 1/4 cup coconut flour (which replaces 1 cup flour)
                    let eggs = max(1, Int(amount)) 
                    return "Add \(eggs) extra egg(s) and increase liquid by 20% to balance moisture."
                }
            ),
            
            // SUGARS
            SubstitutionRule(
                targetIngredient: "sugar",
                substituteName: "Erythritol",
                ratio: 1.3, // Erythritol is 70% as sweet, so use ~1.3x
                type: .sweetnessAdjustment,
                warning: "Cooling effect. Recrystallizes when cold.",
                adjustmentRule: { _ in "Powdered erythritol recommended for frostings." }
            ),
            SubstitutionRule(
                targetIngredient: "brown sugar",
                substituteName: "Brown Swerve / Gold Erythritol",
                ratio: 1.0,
                type: .direct,
                warning: nil,
                adjustmentRule: nil
            ),
            
            // MILK/LIQUIDS
            SubstitutionRule(
                targetIngredient: "milk",
                substituteName: "Almond Milk (Unsweetened)",
                ratio: 1.0,
                type: .direct,
                warning: "Nutty flavor.",
                adjustmentRule: nil
            )
        ]
    }
    
    func findSubstitution(for ingredientName: String) -> SubstitutionRule? {
        let lower = ingredientName.lowercased()
        // Simple logic: Find first rule where target matches
        // In "Round 1" improvement, we would use NLP to extract the *core* ingredient (e.g. "sifted flour" -> "flour")
        return rules.first { rule in
            lower.contains(rule.targetIngredient)
        }
    }
    
    struct ChemResult {
        let originalName: String
        let substituteName: String
        let convertedAmount: Double
        let notes: String
        let adjustments: [String]
    }
    
    func analyzeAndSwap(ingredient: RecipeIngredient) -> ChemResult? {
        guard let rule = findSubstitution(for: ingredient.name) else { return nil }
        
        let newAmount = ingredient.amount * rule.ratio
        var adjustments: [String] = []
        
        if let adj = rule.adjustmentRule {
            adjustments.append(adj(ingredient.amount))
        }
        
        return ChemResult(
            originalName: ingredient.name,
            substituteName: rule.substituteName,
            convertedAmount: newAmount,
            notes: rule.warning ?? "",
            adjustments: adjustments
        )
    }
}
