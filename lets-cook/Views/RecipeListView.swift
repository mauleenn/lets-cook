//
//  RecipeListView.swift -- UI to show all recipes.
//  lets-cook
//
//  Created by Mauleen Ndlovu on 11/12/25.
//

import SwiftUI
import CoreData

struct RecipeListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(sortDescriptors: [NSSortDescriptor(keyPath: \RecipeEntity.name, ascending: true)], animation: .default)
    
    private var recipes: FetchedResults<RecipeEntity>
    
    @State private var showingAddRecipe = false
    
    // Specify grid layout
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
            NavigationView {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(recipes) { recipe in
                            NavigationLink(destination: RecipeDetailView(recipe: recipe)) {
                                VStack(alignment: .leading, spacing: 8) {
                                   
                                    if let imageData = recipe.image,
                                       let uiImage = UIImage(data: imageData) {
                                        Image(uiImage: uiImage)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 120, width: 120)
                                            .cornerRadius(12)
                                            .clipped()
                                    } else {
                                        Rectangle()
                                            .fill(Color.gray.opacity(0.2))
                                            .frame(height: 120)
                                            .cornerRadius(12)
                                    }
                                    
                                    Text(recipe.name ?? "Unknown Recipe")
                                        .font(.headline)
                                        .foregroundColor(.primary)
                                        .lineLimit(1)
                                }
                                .padding()
                                .background(Color(.systemBackground))
                                .cornerRadius(12)
                                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                            }
                        }
                        .onDelete(perform: deleteRecipe)
                    }
                    .padding()
                }
                .navigationTitle("Recipes")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: { showingAddRecipe = true }) {
                            Image(systemName: "plus")
                        }
                    }
                }
                .sheet(isPresented: $showingAddRecipe) {
                    AddRecipeView()
                        .environment(\.managedObjectContext, viewContext)
                }
            }
        }
        
        private func deleteRecipe(offsets: IndexSet) {
            withAnimation {
                offsets.map { recipes[$0] }.forEach(viewContext.delete)
                do {
                    try viewContext.save()
                } catch {
                    print("Failed to delete recipe: \(error.localizedDescription)")
                }
            }
        }
    }

    #Preview {
        RecipeListView()
    }
