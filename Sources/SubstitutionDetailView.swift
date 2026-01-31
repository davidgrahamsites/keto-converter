import SwiftUI

struct SubstitutionDetailView: View {
    let substitution: Substitution
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // Header with Swap Visual
                HStack(alignment: .center, spacing: 15) {
                    VStack {
                        Text(substitution.originalIngredient)
                            .font(.title3)
                            .foregroundColor(.secondary)
                            .strikethrough()
                        Text("High Carb")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                    
                    Image(systemName: "arrow.right")
                        .font(.title)
                        .foregroundColor(.gray)
                    
                    VStack {
                        Text(substitution.substituteName)
                            .font(.title2)
                            .bold()
                            .foregroundColor(.green)
                        Text("Keto Friendly")
                            .font(.caption)
                            .foregroundColor(.green)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(12)
                
                Divider()
                
                // Ratio
                SectionHeader(title: "Substitution Ratio", icon: "scalemass")
                Text(substitution.ratio)
                    .font(.body)
                    .padding(.leading)
                
                // Notes
                SectionHeader(title: "Tips & Notes", icon: "lightbulb")
                Text(substitution.notes)
                    .font(.body)
                    .padding(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                
                // Impact
                SectionHeader(title: "Impact", icon: "leaf")
                HStack {
                    Text("Saves approx.")
                    Text("\(Int(substitution.netCarbSavings))g")
                        .bold()
                        .foregroundColor(.green)
                    Text("net carbs per 100g")
                }
                .padding(.leading)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SectionHeader: View {
    let title: String
    let icon: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.accentColor)
            Text(title)
                .font(.headline)
        }
    }
}
