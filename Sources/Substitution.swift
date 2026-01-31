import Foundation

struct Substitution: Identifiable, Codable {
    var id = UUID()
    let originalIngredient: String
    let substituteName: String
    let ratio: String
    let notes: String
    let netCarbSavings: Double // g saved per 100g roughly
    let category: String
}
