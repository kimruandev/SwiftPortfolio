//
//  Constants.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI

// MARK: - App Constants
struct AppConstants {
    
    // MARK: - UI Constants
    struct UI {
        static let cornerRadius: CGFloat = 12
        static let shadowRadius: CGFloat = 4
        static let padding: CGFloat = 16
        static let smallPadding: CGFloat = 8
        static let largePadding: CGFloat = 24
        
        static let iconSize: CGFloat = 24
        static let smallIconSize: CGFloat = 16
        static let largeIconSize: CGFloat = 32
        
        static let buttonHeight: CGFloat = 44
        static let cardMinHeight: CGFloat = 60
        
        static let animationDuration: Double = 0.3
        static let longAnimationDuration: Double = 0.6
    }
    
    // MARK: - Chart Constants
    struct Charts {
        static let defaultHeight: CGFloat = 200
        static let smallHeight: CGFloat = 150
        static let largeHeight: CGFloat = 300
        
        static let pieChartInnerRadius: Double = 0.618 // Golden ratio
        static let barCornerRadius: CGFloat = 4
        static let lineWidth: CGFloat = 3
        
        static let maxDataPoints: Int = 30
        static let legendColumns: Int = 2
    }
    
    // MARK: - Category Icons
    struct CategoryIcons {
        static let default1: String = "folder"
        
        static let food = "fork.knife"
        static let transport = "car.fill"
        static let entertainment = "gamecontroller.fill"
        static let health = "heart.fill"
        static let education = "book.fill"
        static let home = "house.fill"
        static let clothing = "tshirt.fill"
        static let finance = "creditcard.fill"
        static let technology = "laptop"
        static let travel = "airplane"
        static let shopping = "cart.fill"
        static let beauty = "paintbrush.fill"
        static let gifts = "gift.fill"
        static let business = "briefcase.fill"
        static let phone = "phone.fill"
        
        static let all: [String] = [
            default1, food, transport, entertainment, health,
            education, home, clothing, finance, technology,
            travel, shopping, beauty, gifts, business, phone
        ]
    }
    
    // MARK: - Category Colors
    struct CategoryColors {
        static let blue = "blue"
        static let red = "red"
        static let green = "green"
        static let orange = "orange"
        static let purple = "purple"
        static let pink = "pink"
        static let yellow = "yellow"
        
        static let all: [String] = [
            blue, red, green, orange, purple, pink, yellow
        ]
        
        static func color(for name: String) -> Color {
            Color.categoryColor(for: name)
        }
    }
    
    // MARK: - Formatting
    struct Formatting {
        static let currencyLocale = "pt_BR"
        static let dateFormat = "dd/MM/yyyy"
        static let shortDateFormat = "dd/MM"
        static let monthYearFormat = "MMMM yyyy"
        
        static func currency(_ value: Double) -> String {
            let formatter = NumberFormatter()
            formatter.numberStyle = .currency
            formatter.locale = Locale(identifier: currencyLocale)
            return formatter.string(from: NSNumber(value: value)) ?? "R$ 0,00"
        }
        
        static func date(_ date: Date, format: String = dateFormat) -> String {
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: currencyLocale)
            formatter.dateFormat = format
            return formatter.string(from: date)
        }
    }
    
    // MARK: - Default Categories
    struct DefaultCategories {
        static let categories: [(name: String, icon: String, color: String)] = [
            ("Alimentação", CategoryIcons.food, CategoryColors.orange),
            ("Transporte", CategoryIcons.transport, CategoryColors.blue),
            ("Lazer", CategoryIcons.entertainment, CategoryColors.purple),
            ("Saúde", CategoryIcons.health, CategoryColors.red),
            ("Educação", CategoryIcons.education, CategoryColors.green),
            ("Casa", CategoryIcons.home, CategoryColors.yellow),
            ("Roupas", CategoryIcons.clothing, CategoryColors.pink)
        ]
    }
    
    // MARK: - Validation
    struct Validation {
        static let maxTitleLength = 50
        static let maxNotesLength = 200
        static let maxCategoryNameLength = 30
        static let minAmount = 0.01
        static let maxAmount = 999999.99
    }
    
    // MARK: - Error Messages
    struct ErrorMessages {
        static let titleRequired = "O título é obrigatório"
        static let amountRequired = "O valor é obrigatório"
        static let amountInvalid = "Digite um valor válido maior que zero"
        static let categoryNameRequired = "O nome da categoria é obrigatório"
        static let categoryExists = "Já existe uma categoria com este nome"
        static let titleTooLong = "O título deve ter no máximo \(Validation.maxTitleLength) caracteres"
        static let notesTooLong = "As observações devem ter no máximo \(Validation.maxNotesLength) caracteres"
        static let categoryNameTooLong = "O nome da categoria deve ter no máximo \(Validation.maxCategoryNameLength) caracteres"
        static let amountTooHigh = "O valor deve ser menor que R$ \(Formatting.currency(Validation.maxAmount))"
    }
    
    // MARK: - User Defaults Keys
    struct UserDefaultsKeys {
        static let hasLaunchedBefore = "hasLaunchedBefore"
        static let selectedTheme = "selectedTheme"
        static let lastSelectedFilter = "lastSelectedFilter"
        static let showOnboarding = "showOnboarding"
    }
    
    // MARK: - Accessibility
    struct Accessibility {
        static let addExpenseButton = "Adicionar nova despesa"
        static let editExpenseButton = "Editar despesa"
        static let deleteExpenseButton = "Excluir despesa"
        static let addCategoryButton = "Adicionar nova categoria"
        static let filterButton = "Filtrar despesas"
        static let searchField = "Campo de pesquisa de despesas"
        static let expenseAmount = "Valor da despesa"
        static let expenseDate = "Data da despesa"
        static let categoryIcon = "Ícone da categoria"
    }
}

// MARK: - App Theme
struct AppTheme {
    
    // MARK: - Colors
    struct Colors {
        static let primary = Color.blue
        static let secondary = Color.secondary
        static let background = Color(.systemBackground)
        static let secondaryBackground = Color(.secondarySystemBackground)
        static let cardBackground = Color(.systemGray6)
        
        static let success = Color.green
        static let warning = Color.orange
        static let error = Color.red
        static let info = Color.blue
    }
    
    // MARK: - Typography
    struct Typography {
        static let largeTitle = Font.largeTitle.weight(.bold)
        static let title = Font.title.weight(.semibold)
        static let headline = Font.headline.weight(.medium)
        static let body = Font.body
        static let caption = Font.caption
        
        static let currency = Font.title2.weight(.semibold)
        static let cardTitle = Font.body.weight(.medium)
        static let cardSubtitle = Font.caption.weight(.regular)
    }
    
    // MARK: - Spacing
    struct Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }
}
