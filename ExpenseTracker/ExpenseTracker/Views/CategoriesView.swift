//
//  CategoriesView.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI

struct CategoriesView: View {
    @EnvironmentObject var viewModel: ExpenseViewModel
    @State private var showingAddCategory = false
    
    var body: some View {
        NavigationView {
            Group {
                if viewModel.categories.isEmpty {
                    EmptyCategoriesView()
                } else {
                    categoriesList
                }
            }
            .navigationTitle("Categorias")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddCategory = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddCategory) {
                AddCategoryView()
                    .environmentObject(viewModel)
            }
        }
    }
    
    private var categoriesList: some View {
        List {
            ForEach(viewModel.categories, id: \.id) { category in
                CategoryRow(category: category)
            }
            .onDelete(perform: deleteCategory)
        }
    }
    
    private func deleteCategory(at offsets: IndexSet) {
        for index in offsets {
            let category = viewModel.categories[index]
            viewModel.deleteCategory(category)
        }
    }
}

struct CategoryRow: View {
    let category: Category
    
    var body: some View {
        HStack(spacing: 12) {
            // Ícone da categoria
            ZStack {
                Circle()
                    .fill(category.categoryColor)
                    .frame(width: 40, height: 40)
                
                Image(systemName: category.wrappedIcon)
                    .font(.system(size: 16))
                    .foregroundColor(.white)
            }
            
            // Detalhes da categoria
            VStack(alignment: .leading, spacing: 4) {
                Text(category.wrappedName)
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
                
                HStack {
                    Text("\(category.expensesArray.count) despesas")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(NumberFormatter.currency.string(from: NSNumber(value: category.totalAmount)) ?? "R$ 0,00")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

struct EmptyCategoriesView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "folder")
                .font(.system(size: 60))
                .foregroundColor(.secondary)
            
            Text("Nenhuma categoria encontrada")
                .font(.title3)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            Text("Toque no botão + para criar sua primeira categoria")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

#Preview {
    CategoriesView()
        .environmentObject(ExpenseViewModel())
}
