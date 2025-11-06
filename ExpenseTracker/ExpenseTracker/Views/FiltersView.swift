//
//  FiltersView.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI

struct FiltersView: View {
    @EnvironmentObject var viewModel: ExpenseViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedFilter: ExpenseFilter
    @State private var selectedCategory: Category?
    
    init() {
        _selectedFilter = State(initialValue: .all)
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section("Período") {
                    ForEach(ExpenseFilter.allCases, id: \.self) { filter in
                        HStack {
                            Text(filter.rawValue)
                            Spacer()
                            if selectedFilter == filter {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                                    .font(.body.weight(.semibold))
                            }
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedFilter = filter
                        }
                    }
                }
                
                Section("Categoria") {
                    HStack {
                        Text("Todas as categorias")
                        Spacer()
                        if selectedCategory == nil {
                            Image(systemName: "checkmark")
                                .foregroundColor(.blue)
                                .font(.body.weight(.semibold))
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        selectedCategory = nil
                    }
                    
                    ForEach(viewModel.categories, id: \.id) { category in
                        HStack {
                            // Ícone da categoria
                            ZStack {
                                Circle()
                                    .fill(category.categoryColor)
                                    .frame(width: 24, height: 24)
                                
                                Image(systemName: category.wrappedIcon)
                                    .font(.system(size: 12))
                                    .foregroundColor(.white)
                            }
                            
                            Text(category.wrappedName)
                            
                            Spacer()
                            
                            if selectedCategory?.id == category.id {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                                    .font(.body.weight(.semibold))
                            }
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedCategory = category
                        }
                    }
                }
                
                Section {
                    Button("Limpar Filtros") {
                        selectedFilter = .all
                        selectedCategory = nil
                    }
                    .foregroundColor(.red)
                }
            }
            .navigationTitle("Filtros")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Aplicar") {
                        applyFilters()
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
            .onAppear {
                loadCurrentFilters()
            }
        }
    }
    
    private func loadCurrentFilters() {
        selectedFilter = viewModel.selectedFilter
        selectedCategory = viewModel.selectedCategory
    }
    
    private func applyFilters() {
        viewModel.applyFilter(selectedFilter)
        viewModel.applyCategoryFilter(selectedCategory)
    }
}

#Preview {
    FiltersView()
        .environmentObject(ExpenseViewModel())
}
