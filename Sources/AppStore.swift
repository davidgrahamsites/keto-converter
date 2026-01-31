import SwiftUI
import Vision

// Main ViewModel for the App
@MainActor
class AppStore: ObservableObject {
    @Published var activeRecipe: Recipe?
    @Published var recipes: [Recipe] = [] // In real app, load from SwiftData
    @Published var isProcessing: Bool = false
    
    // Services
    private let parser = ParsingService.shared
    private let chemistry = ChemistryEngine.shared
    private let ocr = OCRService.shared
    
    func createNewRecipe() {
        self.activeRecipe = Recipe(title: "New Recipe", instructions: [])
    }
    
    func importFromText(_ rText: String) {
        let lines = rText.components(separatedBy: .newlines)
        var ingredients: [RecipeIngredient] = []
        var instructions: [String] = []
        
        for line in lines {
            // Rough heuristic: if it has amount or is short, maybe ingredient?
            // "Round 1" Parser will try to grab amount.
            let ing = parser.parseLine(line)
            if ing.amount > 0 || ing.name.lowercased().contains("salt") {
                ingredients.append(ing)
            } else {
                if !line.isEmpty { instructions.append(line) }
            }
        }
        
        // APPLY CHEMISTRY AUTO-CONVERT
        var processedIngredients: [RecipeIngredient] = []
        for ing in ingredients {
            var newIng = ing
            if let result = chemistry.analyzeAndSwap(ingredient: ing) {
                newIng.isLowCarb = false
                newIng.substitutionName = result.substituteName
                newIng.substitutionNotes = result.notes + (result.adjustments.isEmpty ? "" : "\n" + result.adjustments.joined(separator: "\n"))
                // In a real flow, we might want to store the "Keto Amount" separately so we can toggle
                // For now, we just note it.
            }
            processedIngredients.append(newIng)
        }
        
        self.activeRecipe = Recipe(
            title: "Imported Recipe",
            originalText: rText,
            ingredients: processedIngredients,
            instructions: instructions
        )
    }
    
    func scanImage(_ image: PlatformImage) {
        self.isProcessing = true
        ocr.recognizeText(from: image) { [weak self] result in
            DispatchQueue.main.async {
                self?.isProcessing = false
                switch result {
                case .success(let text):
                    self?.importFromText(text)
                case .failure(let error):
                    print("OCR Error: \(error)")
                }
            }
        }
    }
}
