import Foundation

class SubstitutionStore: ObservableObject {
    @Published var substitutions: [Substitution] = [
        Substitution(
            originalIngredient: "Wheat Flour",
            substituteName: "Almond Flour",
            ratio: "1:1",
            notes: "Denser texture. Best for cookies, tart crusts, and quick breads. Avoid for yeast breads.",
            netCarbSavings: 70.0,
            category: "Baking"
        ),
        Substitution(
            originalIngredient: "Wheat Flour",
            substituteName: "Coconut Flour",
            ratio: "1:4 (1 cup wheat = 1/4 cup coconut)",
            notes: "Highly absorbent. Requires extra eggs/liquid. Has a slight coconut flavor.",
            netCarbSavings: 65.0,
            category: "Baking"
        ),
        Substitution(
            originalIngredient: "Sugar",
            substituteName: "Erythritol",
            ratio: "1:1",
            notes: "70% as sweet as sugar. Cooling effect in mouth. Calorie-free.",
            netCarbSavings: 100.0,
            category: "Baking"
        ),
        Substitution(
            originalIngredient: "Rice",
            substituteName: "Cauliflower Rice",
            ratio: "1:1",
            notes: "Pulse florets in food processor. Steam or stir-fry. Do not overcook to avoid mushiness.",
            netCarbSavings: 23.0,
            category: "Cooking"
        ),
        Substitution(
            originalIngredient: "Mashed Potatoes",
            substituteName: "Mashed Cauliflower",
            ratio: "1:1",
            notes: "Steam until very tender, then puree with butter/cream. Add garlic/cheese for flavor.",
            netCarbSavings: 12.0,
            category: "Cooking"
        ),
        Substitution(
            originalIngredient: "Pasta",
            substituteName: "Zucchini Noodles",
            ratio: "1:1",
            notes: "Spiralize zucchini. Salt and drain to remove water. Sauté briefly.",
            netCarbSavings: 25.0,
            category: "Cooking"
        ),
        Substitution(
            originalIngredient: "Breadcrumbs",
            substituteName: "Crushed Pork Rinds",
            ratio: "1:1",
            notes: "Pulse pork rinds in food processor. Great for breading meats.",
            netCarbSavings: 40.0,
            category: "Cooking"
        ),
         Substitution(
            originalIngredient: "Potato Chips",
            substituteName: "Cheese Crisps",
            ratio: "1:1",
            notes: "Bake mounds of parmesan cheese until crispy.",
            netCarbSavings: 50.0,
            category: "Snacks"
        )
    ]
}
