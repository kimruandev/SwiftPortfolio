//
//  ExpenseModel.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import Foundation
import SwiftUI

// MARK: - Expense Extension
extension Expense {
    var wrappedTitle: String {
        title ?? "Despesa sem título"
    }
    
    var wrappedNotes: String {
        notes ?? ""
    }
    
    var wrappedDate: Date {
        date ?? Date()
    }
    
    var wrappedCategory: Category? {
        category
    }
    
    var formattedAmount: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: NSNumber(value: amount)) ?? "R$ 0,00"
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: wrappedDate)
    }
}

// MARK: - Category Extension
extension Category {
    var wrappedName: String {
        name ?? "Categoria sem nome"
    }
    
    var wrappedIcon: String {
        icon ?? "folder"
    }
    
    var wrappedColor: String {
        color ?? "blue"
    }
    
    var categoryColor: Color {
        switch wrappedColor {
        case "red":
            return .red
        case "blue":
            return .blue
        case "green":
            return .green
        case "orange":
            return .orange
        case "purple":
            return .purple
        case "pink":
            return .pink
        case "yellow":
            return .yellow
        default:
            return .blue
        }
    }
    
    var expensesArray: [Expense] {
        let set = expenses as? Set<Expense> ?? []
        return set.sorted { $0.wrappedDate > $1.wrappedDate }
    }
    
    var totalAmount: Double {
        expensesArray.reduce(0) { $0 + $1.amount }
    }
}

// MARK: - Expense Filter
enum ExpenseFilter: String, CaseIterable {
    case all = "Todas"
    case today = "Hoje"
    case week = "Esta Semana"
    case month = "Este Mês"
    case year = "Este Ano"
    
    func predicate() -> NSPredicate? {
        let calendar = Calendar.current
        let now = Date()
        
        switch self {
        case .all:
            return nil
        case .today:
            let startOfDay = calendar.startOfDay(for: now)
            let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay)!
            return NSPredicate(format: "date >= %@ AND date < %@", startOfDay as NSDate, endOfDay as NSDate)
        case .week:
            let startOfWeek = calendar.dateInterval(of: .weekOfYear, for: now)?.start ?? now
            let endOfWeek = calendar.dateInterval(of: .weekOfYear, for: now)?.end ?? now
            return NSPredicate(format: "date >= %@ AND date < %@", startOfWeek as NSDate, endOfWeek as NSDate)
        case .month:
            let startOfMonth = calendar.dateInterval(of: .month, for: now)?.start ?? now
            let endOfMonth = calendar.dateInterval(of: .month, for: now)?.end ?? now
            return NSPredicate(format: "date >= %@ AND date < %@", startOfMonth as NSDate, endOfMonth as NSDate)
        case .year:
            let startOfYear = calendar.dateInterval(of: .year, for: now)?.start ?? now
            let endOfYear = calendar.dateInterval(of: .year, for: now)?.end ?? now
            return NSPredicate(format: "date >= %@ AND date < %@", startOfYear as NSDate, endOfYear as NSDate)
        }
    }
}

// MARK: - Chart Data Models
struct ChartDataPoint: Identifiable {
    let id = UUID()
    let category: String
    let amount: Double
    let color: Color
}

struct DailyExpense: Identifiable {
    let id = UUID()
    let date: Date
    let amount: Double
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM"
        return formatter.string(from: date)
    }
}
