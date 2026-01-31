import SwiftUI

struct ContentView: View {
    @StateObject private var store = SubstitutionStore()
    @State private var searchText = ""
    
    var filteredSubstitutions: [Substitution] {
        if searchText.isEmpty {
            return store.substitutions
        } else {
            return store.substitutions.filter {
                $0.originalIngredient.localizedCaseInsensitiveContains(searchText) ||
                $0.substituteName.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredSubstitutions) { substitution in
                NavigationLink(destination: SubstitutionDetailView(substitution: substitution)) {
                    VStack(alignment: .leading) {
                        Text(substitution.originalIngredient)
                            .font(.headline)
                            .strikethrough(color: .red) 
                        HStack {
                            Image(systemName: "arrow.right.circle.fill")
                                .foregroundColor(.green)
                            Text(substitution.substituteName)
                                .font(.title3)
                                .fontWeight(.semibold)
                                .foregroundColor(.green)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .searchable(text: $searchText, prompt: "Search ingredient (e.g. Flour)")
            .navigationTitle("Keto Swaps")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        // Info/About action
                    }) {
                        Image(systemName: "info.circle")
                    }
                }
            }
        }
    }
}
