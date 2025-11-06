//
//  AddCategoryView.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI

struct AddCategoryView: View {
    @EnvironmentObject var viewModel: ExpenseViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var name = ""
    @State private var selectedIcon = "folder"
    @State private var selectedColor = "blue"
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    private let availableIcons = [
        "folder", "fork.knife", "car.fill", "gamecontroller.fill",
        "heart.fill", "book.fill", "house.fill", "tshirt.fill",
        "creditcard.fill", "phone.fill", "laptop", "gift.fill",
        "briefcase.fill", "airplane", "cart.fill", "paintbrush.fill"
    ]
    
    private let availableColors = [
        "blue", "red", "green", "orange", "purple", "pink", "yellow"
    ]
    
    var body: some View {
        NavigationView {
            Form {
                Section("Informações da Categoria") {
                    TextField("Nome da categoria", text: $name)
                        .textInputAutocapitalization(.words)
                }
                
                Section("Visualização") {
                    HStack {
                        Spacer()
                        
                        VStack(spacing: 8) {
                            ZStack {
                                Circle()
                                    .fill(colorFromString(selectedColor))
                                    .frame(width: 60, height: 60)
                                
                                Image(systemName: selectedIcon)
                                    .font(.system(size: 24))
                                    .foregroundColor(.white)
                            }
                            
                            Text(name.isEmpty ? "Nova Categoria" : name)
                                .font(.caption)
                                .fontWeight(.medium)
                        }
                        
                        Spacer()
                    }
                    .padding(.vertical)
                }
                
                Section("Ícone") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                        ForEach(availableIcons, id: \.self) { icon in
                            IconSelectionButton(
                                icon: icon,
                                color: colorFromString(selectedColor),
                                isSelected: selectedIcon == icon
                            ) {
                                selectedIcon = icon
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section("Cor") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 12) {
                        ForEach(availableColors, id: \.self) { color in
                            ColorSelectionButton(
                                color: colorFromString(color),
                                isSelected: selectedColor == color
                            ) {
                                selectedColor = color
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Nova Categoria")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Salvar") {
                        saveCategory()
                    }
                    .fontWeight(.semibold)
                    .disabled(name.isEmpty)
                }
            }
            .alert("Erro", isPresented: $showingAlert) {
                Button("OK") { }
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    private func colorFromString(_ colorName: String) -> Color {
        switch colorName {
        case "red": return .red
        case "blue": return .blue
        case "green": return .green
        case "orange": return .orange
        case "purple": return .purple
        case "pink": return .pink
        case "yellow": return .yellow
        default: return .blue
        }
    }
    
    private func saveCategory() {
        guard !name.isEmpty else {
            showAlert("O nome da categoria é obrigatório")
            return
        }
        
        // Verificar se já existe uma categoria com o mesmo nome
        let existingCategory = viewModel.categories.first { $0.wrappedName.lowercased() == name.lowercased() }
        if existingCategory != nil {
            showAlert("Já existe uma categoria com este nome")
            return
        }
        
        viewModel.addCategory(name: name, icon: selectedIcon, color: selectedColor)
        dismiss()
    }
    
    private func showAlert(_ message: String) {
        alertMessage = message
        showingAlert = true
    }
}

struct IconSelectionButton: View {
    let icon: String
    let color: Color
    let isSelected: Bool
    let onSelect: () -> Void
    
    var body: some View {
        Button(action: onSelect) {
            ZStack {
                Circle()
                    .fill(isSelected ? color : Color(.systemGray5))
                    .frame(width: 40, height: 40)
                
                Image(systemName: icon)
                    .font(.system(size: 16))
                    .foregroundColor(isSelected ? .white : .secondary)
            }
        }
        .scaleEffect(isSelected ? 1.1 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

struct ColorSelectionButton: View {
    let color: Color
    let isSelected: Bool
    let onSelect: () -> Void
    
    var body: some View {
        Button(action: onSelect) {
            Circle()
                .fill(color)
                .frame(width: 30, height: 30)
                .overlay(
                    Circle()
                        .stroke(Color.primary, lineWidth: isSelected ? 3 : 0)
                )
                .overlay(
                    Circle()
                        .stroke(Color.white, lineWidth: isSelected ? 1 : 0)
                )
        }
        .scaleEffect(isSelected ? 1.2 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

#Preview {
    AddCategoryView()
        .environmentObject(ExpenseViewModel())
}
