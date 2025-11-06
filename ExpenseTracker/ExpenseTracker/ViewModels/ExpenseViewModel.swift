//
//  ExpenseViewModel.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import Foundation
import CoreData
import SwiftUI
import Combine

class ExpenseViewModel: ObservableObject {
    private let persistenceController = PersistenceController.shared
    private var cancellables = Set<AnyCancellable>()
    
    @Published var expenses: [Expense] = []
    @Published var categories: [Category] = []
    @Published var selectedFilter: ExpenseFilter = .all
    @Published var selectedCategory: Category?
    @Published var searchText = ""
    
    // Chart data
    @Published var categoryChartData: [ChartDataPoint] = []
    @Published var dailyExpenseData: [DailyExpense] = []
    
    init() {
        fetchExpenses()
        fetchCategories()
        setupDefaultCategories()
    }
    
    // MARK: - Core Data Operations
    
    func fetchExpenses() {
        let request: NSFetchRequest<Expense> = Expense.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Expense.date, ascending: false)]
        
        // Apply filters
        var predicates: [NSPredicate] = []
        
        if let filterPredicate = selectedFilter.predicate() {
            predicates.append(filterPredicate)
        }
        
        if let selectedCategory = selectedCategory {
            predicates.append(NSPredicate(format: "category == %@", selectedCategory))
        }
        
        if !searchText.isEmpty {
            predicates.append(NSPredicate(format: "title CONTAINS[cd] %@", searchText))
        }
        
        if !predicates.isEmpty {
            request.predicate = NSCompoundPredicate(andPredicateWithSubpredicates: predicates)
        }
        
        do {
            expenses = try persistenceController.container.viewContext.fetch(request)
            updateChartData()
        } catch {
            print("Erro ao buscar despesas: \(error)")
        }
    }
    
    func fetchCategories() {
        let request: NSFetchRequest<Category> = Category.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Category.name, ascending: true)]
        
        do {
            categories = try persistenceController.container.viewContext.fetch(request)
        } catch {
            print("Erro ao buscar categorias: \(error)")
        }
    }
    
    func addExpense(title: String, amount: Double, date: Date, notes: String, category: Category?) {
        let context = persistenceController.container.viewContext
        
        let expense = Expense(context: context)
        expense.id = UUID()
        expense.title = title
        expense.amount = amount
        expense.date = date
        expense.notes = notes
        expense.category = category
        
        persistenceController.save()
        fetchExpenses()
    }
    
    func updateExpense(_ expense: Expense, title: String, amount: Double, date: Date, notes: String, category: Category?) {
        expense.title = title
        expense.amount = amount
        expense.date = date
        expense.notes = notes
        expense.category = category
        
        persistenceController.save()
        fetchExpenses()
    }
    
    func deleteExpense(_ expense: Expense) {
        let context = persistenceController.container.viewContext
        context.delete(expense)
        persistenceController.save()
        fetchExpenses()
    }
    
    func addCategory(name: String, icon: String, color: String) {
        let context = persistenceController.container.viewContext
        
        let category = Category(context: context)
        category.id = UUID()
        category.name = name
        category.icon = icon
        category.color = color
        
        persistenceController.save()
        fetchCategories()
    }
    
    func deleteCategory(_ category: Category) {
        let context = persistenceController.container.viewContext
        context.delete(category)
        persistenceController.save()
        fetchCategories()
        fetchExpenses()
    }
    
    // MARK: - Filtering and Search
    
    func applyFilter(_ filter: ExpenseFilter) {
        selectedFilter = filter
        fetchExpenses()
    }
    
    func applyCategoryFilter(_ category: Category?) {
        selectedCategory = category
        fetchExpenses()
    }
    
    func applySearch(_ text: String) {
        searchText = text
        fetchExpenses()
    }
    
    func clearFilters() {
        selectedFilter = .all
        selectedCategory = nil
        searchText = ""
        fetchExpenses()
    }
    
    // MARK: - Chart Data
    
    private func updateChartData() {
        updateCategoryChartData()
        updateDailyExpenseData()
    }
    
    private func updateCategoryChartData() {
        let groupedExpenses = Dictionary(grouping: expenses) { $0.category }
        
        categoryChartData = groupedExpenses.compactMap { (category, expenses) in
            guard let category = category else { return nil }
            let totalAmount = expenses.reduce(0) { $0 + $1.amount }
            return ChartDataPoint(
                category: category.wrappedName,
                amount: totalAmount,
                color: category.categoryColor
            )
        }
        .sorted { $0.amount > $1.amount }
    }
    
    private func updateDailyExpenseData() {
        let calendar = Calendar.current
        let groupedByDay = Dictionary(grouping: expenses) { expense in
            calendar.startOfDay(for: expense.wrappedDate)
        }
        
        dailyExpenseData = groupedByDay.map { (date, expenses) in
            let totalAmount = expenses.reduce(0) { $0 + $1.amount }
            return DailyExpense(date: date, amount: totalAmount)
        }
        .sorted { $0.date < $1.date }
    }
    
    // MARK: - Statistics
    
    var totalExpenses: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }
    
    var averageExpense: Double {
        guard !expenses.isEmpty else { return 0 }
        return totalExpenses / Double(expenses.count)
    }
    
    var expenseCount: Int {
        expenses.count
    }
    
    var formattedTotal: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: NSNumber(value: totalExpenses)) ?? "R$ 0,00"
    }
    
    var formattedAverage: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: NSNumber(value: averageExpense)) ?? "R$ 0,00"
    }
    
    // MARK: - Setup Default Categories
    
    private func setupDefaultCategories() {
        // Verificar se já existem categorias
        let request: NSFetchRequest<Category> = Category.fetchRequest()
        
        do {
            let existingCategories = try persistenceController.container.viewContext.fetch(request)
            if existingCategories.isEmpty {
                // Criar categorias padrão
                let defaultCategories = [
                    ("Alimentação", "fork.knife", "orange"),
                    ("Transporte", "car.fill", "blue"),
                    ("Lazer", "gamecontroller.fill", "purple"),
                    ("Saúde", "heart.fill", "red"),
                    ("Educação", "book.fill", "green"),
                    ("Casa", "house.fill", "yellow"),
                    ("Roupas", "tshirt.fill", "pink")
                ]
                
                for (name, icon, color) in defaultCategories {
                    addCategory(name: name, icon: icon, color: color)
                }
            }
        } catch {
            print("Erro ao verificar categorias existentes: \(error)")
        }
    }
}
