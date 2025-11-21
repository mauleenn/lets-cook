//
//  AddRecipeView.swift -- UI to add a new recipe
//  lets-cook
//
//  Created by Mauleen Ndlovu on 11/12/25.
//

import SwiftUI
import PhotosUI

struct AddRecipeView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var ingredients = ""
    @State private var instructions = ""
    @State private var selectedPhoto: PhotosPickerItem? = nil
    @State private var imageData: Data? = nil

    var body: some View {
        NavigationView {
            Form {
                Section("Photo") {
                    PhotosPicker(selection: $selectedPhoto, matching: .images) {
                        HStack {
                            Image(systemName: "photo")
                            Text("Choose a photo")
                        }
                    }
                    .onChange(of: selectedPhoto) { newItem in
                        Task {
                            if let data = try? await newItem?.loadTransferable(type: Data.self) {
                                imageData = data
                            }
                        }
                    }
                    
                    if let data = imageData, let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 200)
                            .cornerRadius(10)
                    }
                }

                Section("Recipe Name") {
                    TextField("Enter name", text: $name)
                }

                Section("Ingredients") {
                    TextEditor(text: $ingredients)
                        .frame(height: 100)
                }

                Section("Instructions") {
                    TextEditor(text: $instructions)
                        .frame(height: 150)
                }

                Button("Add Recipe") {
                    let newRecipe = RecipeEntity(context: viewContext)
                    newRecipe.id = UUID()
                    newRecipe.name = name
                    newRecipe.ingredients = ingredients
                    newRecipe.instructions = instructions

                    do {
                        try viewContext.save()
                        presentationMode.wrappedValue.dismiss()
                    } catch {
                        print("Failed to save recipe: \(error.localizedDescription)")
                    }
                }
            }
            .navigationTitle("Add Recipe")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        addRecipe()
                        dismiss()
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    private func addRecipe() {
        let newRecipe = RecipeEntity(context: viewContext)
        newRecipe.image = imageData
        newRecipe.name = name
        newRecipe.ingredients = ingredients
        newRecipe.instructions = instructions
        
        do {
            try viewContext.save()
        } catch {
            print("Failed to save recipe: \(error.localizedDescription)")
        }
    }
}


#Preview {
    AddRecipeView()
}
