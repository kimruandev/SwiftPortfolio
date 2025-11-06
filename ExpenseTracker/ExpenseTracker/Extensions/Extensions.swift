//
//  Extensions.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI
import Foundation

// MARK: - Date Extensions
extension Date {
    func startOfMonth() -> Date {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month], from: self)
        return calendar.date(from: components) ?? self
    }
    
    func endOfMonth() -> Date {
        let calendar = Calendar.current
        let startOfMonth = self.startOfMonth()
        return calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startOfMonth) ?? self
    }
    
    func startOfWeek() -> Date {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: self)
        return calendar.date(from: components) ?? self
    }
    
    func endOfWeek() -> Date {
        let calendar = Calendar.current
        let startOfWeek = self.startOfWeek()
        return calendar.date(byAdding: .day, value: 6, to: startOfWeek) ?? self
    }
    
    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }
    
    var isYesterday: Bool {
        Calendar.current.isDateInYesterday(self)
    }
    
    var dayOfWeek: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "pt_BR")
        formatter.dateFormat = "EEEE"
        return formatter.string(from: self)
    }
    
    func relativeDateString() -> String {
        if isToday {
            return "Hoje"
        } else if isYesterday {
            return "Ontem"
        } else {
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "pt_BR")
            formatter.dateStyle = .medium
            return formatter.string(from: self)
        }
    }
}

// MARK: - Double Extensions
extension Double {
    func formatAsCurrency() -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: NSNumber(value: self)) ?? "R$ 0,00"
    }
    
    func formatAsDecimal(places: Int = 2) -> String {
        return String(format: "%.\(places)f", self)
    }
}

// MARK: - Color Extensions
extension Color {
    static let expenseRed = Color(red: 0.85, green: 0.26, blue: 0.26)
    static let expenseGreen = Color(red: 0.20, green: 0.68, blue: 0.31)
    static let expenseBlue = Color(red: 0.26, green: 0.54, blue: 0.85)
    static let expenseOrange = Color(red: 0.93, green: 0.59, blue: 0.19)
    static let expensePurple = Color(red: 0.56, green: 0.27, blue: 0.68)
    static let expensePink = Color(red: 0.85, green: 0.26, blue: 0.57)
    static let expenseYellow = Color(red: 0.93, green: 0.84, blue: 0.19)
    
    // Categoria colors com melhor contraste
    static func categoryColor(for colorName: String) -> Color {
        switch colorName.lowercased() {
        case "red":
            return .expenseRed
        case "blue":
            return .expenseBlue
        case "green":
            return .expenseGreen
        case "orange":
            return .expenseOrange
        case "purple":
            return .expensePurple
        case "pink":
            return .expensePink
        case "yellow":
            return .expenseYellow
        default:
            return .expenseBlue
        }
    }
    
    // Cores para gráficos
    static let chartColors: [Color] = [
        .expenseBlue, .expenseOrange, .expenseGreen, .expenseRed,
        .expensePurple, .expensePink, .expenseYellow
    ]
}

// MARK: - String Extensions
extension String {
    func trimmed() -> String {
        return self.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    var isNotEmpty: Bool {
        return !self.trimmed().isEmpty
    }
    
    func toDouble() -> Double? {
        let cleanedString = self.replacingOccurrences(of: ",", with: ".")
        return Double(cleanedString)
    }
}

// MARK: - View Extensions
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
    
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

// MARK: - Custom Shapes
struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

// MARK: - Custom Modifiers
struct CardModifier: ViewModifier {
    let backgroundColor: Color
    let cornerRadius: CGFloat
    let shadowRadius: CGFloat
    
    init(
        backgroundColor: Color = Color(.systemBackground),
        cornerRadius: CGFloat = 12,
        shadowRadius: CGFloat = 4
    ) {
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
        self.shadowRadius = shadowRadius
    }
    
    func body(content: Content) -> some View {
        content
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
            .shadow(color: Color.black.opacity(0.1), radius: shadowRadius, x: 0, y: 2)
    }
}

extension View {
    func cardStyle(
        backgroundColor: Color = Color(.systemBackground),
        cornerRadius: CGFloat = 12,
        shadowRadius: CGFloat = 4
    ) -> some View {
        modifier(CardModifier(
            backgroundColor: backgroundColor,
            cornerRadius: cornerRadius,
            shadowRadius: shadowRadius
        ))
    }
}

// MARK: - Animations
struct SpringAnimation {
    static let gentle = Animation.spring(response: 0.6, dampingFraction: 0.8)
    static let bouncy = Animation.spring(response: 0.4, dampingFraction: 0.6)
    static let quick = Animation.spring(response: 0.3, dampingFraction: 0.9)
}

// MARK: - Haptic Feedback
class HapticManager {
    static let shared = HapticManager()
    
    private init() {}
    
    func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle = .medium) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
    
    func notification(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(type)
    }
    
    func selection() {
        let generator = UISelectionFeedbackGenerator()
        generator.selectionChanged()
    }
}

extension View {
    func onTapGestureWithHaptic(perform action: @escaping () -> Void) -> some View {
        self.onTapGesture {
            HapticManager.shared.impact(.light)
            action()
        }
    }
}
