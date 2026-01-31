import SwiftUI
import PhotosUI

struct DashboardView: View {
    @StateObject private var store = AppStore()
    @State private var showImagePicker = false
    @State private var selectedItem: PhotosPickerItem? = nil
    
    let columns = [
        GridItem(.adaptive(minimum: 160), spacing: 20)
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                Color(UIColor.systemGroupedBackground) 
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading) {
                        Text("My Kitchen")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                            .padding(.top)
                        
                        if store.recipes.isEmpty && store.activeRecipe == nil {
                            // Round 9: Onboarding / Empty State
                            EmptyStateView()
                        } else {
                            LazyVGrid(columns: columns, spacing: 20) {
                                if let active = store.activeRecipe {
                                    NavigationLink(value: active) {
                                        RecipeCard(recipe: active)
                                    }
                                }
                                ForEach(store.recipes) { recipe in
                                    NavigationLink(value: recipe) {
                                        RecipeCard(recipe: recipe)
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                }
                
                // Floating Action Button
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Menu {
                            Button(action: { showImagePicker = true }) {
                                Label("Scan Recipe", systemImage: "camera")
                            }
                            Button(action: { /* Text Import */ }) {
                                Label("Paste Text", systemImage: "doc.text")
                            }
                        } label: {
                            Image(systemName: "plus")
                                .font(.title)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                                .frame(width: 60, height: 60)
                                .background(DesignSystem.Colors.primary)
                                .clipShape(Circle())
                                .shadow(radius: 5)
                        }
                        .padding()
                    }
                }
            }
            .navigationDestination(for: Recipe.self) { recipe in
                RecipeEditorView(recipe: recipe)
            }
            .photosPicker(isPresented: $showImagePicker, selection: $selectedItem, matching: .images)
            .onChange(of: selectedItem) { newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self),
                       let uiImage = UIImage(data: data) {
                        store.scanImage(uiImage)
                    }
                }
            }
        }
    }
}

struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "doc.text.viewfinder")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            Text("No Recipes Yet")
                .font(.title2)
                .fontWeight(.semibold)
            Text("Scan a recipe card or paste text to get started with your Keto journey.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal, 40)
            Spacer()
        }
        .frame(height: 400)
    }
}

// Placeholder for Editor
struct RecipeEditorView: View {
    let recipe: Recipe
    var body: some View {
        VStack {
            Text("Editor for: \(recipe.title)")
            List(recipe.ingredients, id: \.id) { ing in
                HStack {
                    Text("\(ing.amount, specifier: "%.1f") \(ing.unit) \(ing.name)")
                    Spacer()
                    if let sub = ing.substitutionName {
                        Text(sub).foregroundColor(.green).bold()
                    }
                }
                if let notes = ing.substitutionNotes {
                    Text(notes).font(.caption).foregroundColor(.orange)
                }
            }
        }
    }
}
