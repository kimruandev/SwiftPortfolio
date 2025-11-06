//
//  ExpenseListView.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI

struct ExpenseListView: View {
    @EnvironmentObject var viewModel: ExpenseViewModel
    @State private var showingAddExpense = false
    @State private var showingFilters = false
    @State private var editingExpense: Expense?
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Barra de pesquisa
                searchBar
                
                // Filtros ativos
                activeFiltersView
                
                // Lista de despesas
                expensesList
            }
            .navigationTitle("Despesas")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Filtros") {
                        showingFilters = true
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddExpense = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddExpense) {
                AddEditExpenseView(expense: nil)
                    .environmentObject(viewModel)
            }
            .sheet(item: $editingExpense) { expense in
                AddEditExpenseView(expense: expense)
                    .environmentObject(viewModel)
            }
            .sheet(isPresented: $showingFilters) {
                FiltersView()
                    .environmentObject(viewModel)
            }
        }
    }
    
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            
            TextField("Pesquisar despesas...", text: .init(
                get: { viewModel.searchText },
                set: { viewModel.applySearch($0) }
            ))
            .textFieldStyle(PlainTextFieldStyle())
            
            if !viewModel.searchText.isEmpty {
                Button(action: {
                    viewModel.applySearch("")
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .padding(.horizontal)
        .padding(.top, 8)
    }
    
    private var activeFiltersView: some View {
        Group {
            if viewModel.selectedFilter != .all || viewModel.selectedCategory != nil {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        if viewModel.selectedFilter != .all {
                            FilterChip(
                                text: viewModel.selectedFilter.rawValue,
                                onRemove: {
                                    viewModel.applyFilter(.all)
                                }
                            )
                        }
                        
                        if let category = viewModel.selectedCategory {
                            FilterChip(
                                text: category.wrappedName,
                                onRemove: {
                                    viewModel.applyCategoryFilter(nil)
                                }
                            )
                        }
                        
                        Button("Limpar todos") {
                            viewModel.clearFilters()
                        }
                        .font(.caption)
                        .foregroundColor(.blue)
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical, 8)
            }
        }
    }
    
    private var expensesList: some View {
        Group {
            if viewModel.expenses.isEmpty {
                EmptyExpensesView()
            } else {
                List {
                    ForEach(groupedExpenses, id: \.key) { date, expenses in
                        Section(header: Text(formatSectionDate(date))) {
                            ForEach(expenses) { expense in
                                ExpenseRow(expense: expense) {
                                    editingExpense = expense
                                }
                            }
                            .onDelete { indexSet in
                                for index in indexSet {
                                    viewModel.deleteExpense(expenses[index])
                                }
                            }
                        }
                    }
                }
                .listStyle(PlainListStyle())
            }
        }
    }
    
    private var groupedExpenses: [(key: Date, value: [Expense])] {
        let grouped = Dictionary(grouping: viewModel.expenses) { expense in
            Calendar.current.startOfDay(for: expense.wrappedDate)
        }
        return grouped.sorted { $0.key > $1.key }
    }
    
    private func formatSectionDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "pt_BR")
        
        if Calendar.current.isDateInToday(date) {
            return "Hoje"
        } else if Calendar.current.isDateInYesterday(date) {
            return "Ontem"
        } else {
            formatter.dateStyle = .medium
            return formatter.string(from: date)
        }
    }
}

struct ExpenseRow: View {
    let expense: Expense
    let onEdit: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            // Ícone da categoria
            ZStack {
                Circle()
                    .fill(expense.wrappedCategory?.categoryColor ?? .gray)
                    .frame(width: 40, height: 40)
                
                Image(systemName: expense.wrappedCategory?.wrappedIcon ?? "questionmark")
                    .font(.system(size: 16))
                    .foregroundColor(.white)
            }
            
            // Detalhes da despesa
            VStack(alignment: .leading, spacing: 4) {
                Text(expense.wrappedTitle)
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
                
                if !expense.wrappedNotes.isEmpty {
                    Text(expense.wrappedNotes)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
                
                HStack {
                    Text(expense.wrappedCategory?.wrappedName ?? "Sem categoria")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(expense.formattedDate)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            // Valor da despesa
            Text(expense.formattedAmount)
                .font(.body)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
        }
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .onTapGesture {
            onEdit()
        }
    }
}

struct FilterChip: View {
    let text: String
    let onRemove: () -> Void
    
    var body: some View {
        HStack(spacing: 4) {
            Text(text)
                .font(.caption)
                .foregroundColor(.blue)
            
            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .font(.caption2)
                    .foregroundColor(.blue)
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(Color.blue.opacity(0.1))
        .cornerRadius(8)
    }
}

struct EmptyExpensesView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "creditcard")
                .font(.system(size: 60))
                .foregroundColor(.secondary)
            
            Text("Nenhuma despesa encontrada")
                .font(.title3)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            Text("Toque no botão + para adicionar sua primeira despesa")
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
    ExpenseListView()
        .environmentObject(ExpenseViewModel())
}
