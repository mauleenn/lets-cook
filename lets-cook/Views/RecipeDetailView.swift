//
//  RecipeDetailView.swift -- UI to show image, title, times, servings, directions, and ingredients.
//  lets-cook
//
//  Created by Mauleen Ndlovu on 11/12/25.
//

import SwiftUI

struct RecipeDetailView: View {
    var recipe: RecipeEntity

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(recipe.name ?? "Unknown Recipe")
                    .font(.largeTitle)
                    .bold()

                Text("Ingredients")
                    .font(.headline)
                Text(recipe.ingredients ?? "")
                    .padding(.bottom, 10)

                Text("Instructions")
                    .font(.headline)
                Text(recipe.instructions ?? "")
            }
            .padding()
        }
        .navigationTitle(recipe.name ?? "Recipe")
        .navigationBarTitleDisplayMode(.inline)
    }
}

