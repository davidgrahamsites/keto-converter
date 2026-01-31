import SwiftUI

// Round 2: Visual Aesthetics

struct DesignSystem {
    
    struct Colors {
        static let background = Color("AppBackground") // Need to define in Assets or fallback
        static let primary = Color.teal
        static let secondary = Color.mint
        static let accent = Color.orange // For warnings
        static let textPrimary = Color.primary
        static let textSecondary = Color.secondary
        
        // Dynamic gradients
        static let heroGradient = LinearGradient(
            colors: [Color.teal.opacity(0.8), Color.blue.opacity(0.6)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    struct Dimensions {
        static let cornerRadius: CGFloat = 16
        static let padding: CGFloat = 20
    }
}

// Glassmorphism Modifier
struct GlassEffect: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(.thinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: DesignSystem.Dimensions.cornerRadius))
            .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
    }
}

extension View {
    func glassCard() -> some View {
        self.modifier(GlassEffect())
    }
}

// Reusable Components
struct RecipeCard: View {
    let recipe: Recipe
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Placeholder Image or Hero
            Rectangle()
                .fill(DesignSystem.Colors.heroGradient)
                .frame(height: 120)
                .overlay(
                    Image(systemName: "fork.knife")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(recipe.title)
                    .font(.headline)
                    .fontWeight(.bold)
                
                HStack {
                    Label("\(recipe.ingredients.count) ingredients", systemImage: "list.bullet")
                    Spacer()
                    Label("\(recipe.servings) servings", systemImage: "person.2")
                }
                .font(.caption)
                .foregroundColor(.secondary)
            }
            .padding([.horizontal, .bottom])
        }
        .background(Color(UIColor.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: DesignSystem.Dimensions.cornerRadius))
        .shadow(radius: 4)
    }
}
