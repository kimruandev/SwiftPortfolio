//
//  AddEditExpenseView.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI

struct AddEditExpenseView: View {
    @EnvironmentObject var viewModel: ExpenseViewModel
    @Environment(\.dismiss) private var dismiss
    
    let expense: Expense?
    
    @State private var title = ""
    @State private var amount = ""
    @State private var date = Date()
    @State private var notes = ""
    @State private var selectedCategory: Category?
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    private var isEditing: Bool {
        expense != nil
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section("Informações Básicas") {
                    TextField("Título", text: $title)
                        .textInputAutocapitalization(.words)
                    
                    HStack {
                        Text("R$")
                            .foregroundColor(.secondary)
                        TextField("0,00", text: $amount)
                            .keyboardType(.decimalPad)
                    }
                    
                    DatePicker("Data", selection: $date, displayedComponents: [.date])
                }
                
                Section("Categoria") {
                    if viewModel.categories.isEmpty {
                        Text("Nenhuma categoria disponível")
                            .foregroundColor(.secondary)
                    } else {
                        categoryPicker
                    }
                }
                
                Section("Observações") {
                    TextField("Observações (opcional)", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                if isEditing {
                    Section {
                        Button("Excluir Despesa", role: .destructive) {
                            deleteExpense()
                        }
                    }
                }
            }
            .navigationTitle(isEditing ? "Editar Despesa" : "Nova Despesa")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Salvar") {
                        saveExpense()
                    }
                    .fontWeight(.semibold)
                    .disabled(title.isEmpty || amount.isEmpty)
                }
            }
            .alert("Erro", isPresented: $showingAlert) {
                Button("OK") { }
            } message: {
                Text(alertMessage)
            }
            .onAppear {
                loadExpenseData()
            }
        }
    }
    
    private var categoryPicker: some View {
        VStack(spacing: 0) {
            if selectedCategory == nil {
                HStack {
                    Image(systemName: "folder")
                        .foregroundColor(.secondary)
                    Text("Selecionar categoria")
                        .foregroundColor(.secondary)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(.secondary)
                        .font(.caption)
                }
                .padding(.vertical, 8)
            }
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 12) {
                ForEach(viewModel.categories, id: \.id) { category in
                    CategorySelectionCard(
                        category: category,
                        isSelected: selectedCategory?.id == category.id
                    ) {
                        selectedCategory = category
                    }
                }
            }
            .padding(.top, selectedCategory == nil ? 8 : 0)
        }
    }
    
    private func loadExpenseData() {
        guard let expense = expense else { return }
        
        title = expense.wrappedTitle
        amount = String(format: "%.2f", expense.amount)
        date = expense.wrappedDate
        notes = expense.wrappedNotes
        selectedCategory = expense.wrappedCategory
    }
    
    private func saveExpense() {
        guard !title.isEmpty else {
            showAlert("O título é obrigatório")
            return
        }
        
        guard let amountValue = Double(amount.replacingOccurrences(of: ",", with: ".")),
              amountValue > 0 else {
            showAlert("Digite um valor válido maior que zero")
            return
        }
        
        if let existingExpense = expense {
            viewModel.updateExpense(
                existingExpense,
                title: title,
                amount: amountValue,
                date: date,
                notes: notes,
                category: selectedCategory
            )
        } else {
            viewModel.addExpense(
                title: title,
                amount: amountValue,
                date: date,
                notes: notes,
                category: selectedCategory
            )
        }
        
        dismiss()
    }
    
    private func deleteExpense() {
        guard let expense = expense else { return }
        viewModel.deleteExpense(expense)
        dismiss()
    }
    
    private func showAlert(_ message: String) {
        alertMessage = message
        showingAlert = true
    }
}

struct CategorySelectionCard: View {
    let category: Category
    let isSelected: Bool
    let onSelect: () -> Void
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(category.categoryColor)
                    .frame(width: 40, height: 40)
                
                Image(systemName: category.wrappedIcon)
                    .font(.system(size: 16))
                    .foregroundColor(.white)
            }
            
            Text(category.wrappedName)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.primary)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isSelected ? category.categoryColor.opacity(0.1) : Color(.systemGray6))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isSelected ? category.categoryColor : Color.clear, lineWidth: 2)
                )
        )
        .scaleEffect(isSelected ? 1.05 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
        .onTapGesture {
            onSelect()
        }
    }
}

#Preview {
    AddEditExpenseView(expense: nil)
        .environmentObject(ExpenseViewModel())
}
