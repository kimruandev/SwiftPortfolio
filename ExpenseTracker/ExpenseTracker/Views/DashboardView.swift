//
//  DashboardView.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI
import Charts

struct DashboardView: View {
    @EnvironmentObject var viewModel: ExpenseViewModel
    @State private var selectedPeriod: ExpenseFilter = .month
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header com estatísticas
                    statsSection
                    
                    // Filtro de período
                    periodSelector
                    
                    // Gráfico de Pizza - Despesas por Categoria
                    categoryPieChart
                    
                    // Gráfico de Barras - Despesas Diárias
                    dailyExpenseChart
                    
                    // Top Categorias
                    topCategoriesSection
                }
                .padding()
            }
            .navigationTitle("Dashboard")
            .onAppear {
                viewModel.applyFilter(selectedPeriod)
            }
        }
    }
    
    private var statsSection: some View {
        HStack(spacing: 15) {
            StatCard(
                title: "Total Gasto",
                value: viewModel.formattedTotal,
                icon: "creditcard.fill",
                color: .red
            )
            
            StatCard(
                title: "Despesas",
                value: "\(viewModel.expenseCount)",
                icon: "list.number",
                color: .blue
            )
            
            StatCard(
                title: "Média",
                value: viewModel.formattedAverage,
                icon: "chart.bar.fill",
                color: .green
            )
        }
    }
    
    private var periodSelector: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Período")
                .font(.headline)
                .foregroundColor(.primary)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(ExpenseFilter.allCases, id: \.self) { filter in
                        Button(action: {
                            selectedPeriod = filter
                            viewModel.applyFilter(filter)
                        }) {
                            Text(filter.rawValue)
                                .font(.caption)
                                .fontWeight(.medium)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: 15)
                                        .fill(selectedPeriod == filter ? Color.blue : Color.gray.opacity(0.2))
                                )
                                .foregroundColor(selectedPeriod == filter ? .white : .primary)
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }
    
    private var categoryPieChart: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Despesas por Categoria")
                .font(.headline)
                .foregroundColor(.primary)
            
            if viewModel.categoryChartData.isEmpty {
                EmptyChartView(message: "Nenhuma despesa encontrada")
            } else {
                Chart(viewModel.categoryChartData) { dataPoint in
                    SectorMark(
                        angle: .value("Valor", dataPoint.amount),
                        innerRadius: .ratio(0.5)
                    )
                    .foregroundStyle(dataPoint.color)
                    .cornerRadius(5)
                }
                .frame(height: 200)
                .chartLegend(position: .bottom, alignment: .center) {
                    HStack {
                        ForEach(viewModel.categoryChartData.prefix(4)) { dataPoint in
                            HStack(spacing: 4) {
                                Circle()
                                    .fill(dataPoint.color)
                                    .frame(width: 8, height: 8)
                                Text(dataPoint.category)
                                    .font(.caption2)
                            }
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var dailyExpenseChart: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Despesas Diárias")
                .font(.headline)
                .foregroundColor(.primary)
            
            if viewModel.dailyExpenseData.isEmpty {
                EmptyChartView(message: "Nenhuma despesa encontrada")
            } else {
                Chart(viewModel.dailyExpenseData) { dataPoint in
                    BarMark(
                        x: .value("Data", dataPoint.date, unit: .day),
                        y: .value("Valor", dataPoint.amount)
                    )
                    .foregroundStyle(Color.blue.gradient)
                    .cornerRadius(4)
                }
                .frame(height: 150)
                .chartXAxis {
                    AxisMarks(values: .stride(by: .day)) { value in
                        if let date = value.as(Date.self) {
                            AxisValueLabel {
                                Text(date.formatted(.dateTime.day().month(.abbreviated)))
                                    .font(.caption2)
                            }
                        }
                    }
                }
                .chartYAxis {
                    AxisMarks { value in
                        AxisValueLabel {
                            if let doubleValue = value.as(Double.self) {
                                Text("R$ \(Int(doubleValue))")
                                    .font(.caption2)
                            }
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var topCategoriesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Top Categorias")
                .font(.headline)
                .foregroundColor(.primary)
            
            if viewModel.categoryChartData.isEmpty {
                Text("Nenhuma categoria encontrada")
                    .foregroundColor(.secondary)
                    .font(.caption)
            } else {
                ForEach(viewModel.categoryChartData.prefix(5)) { dataPoint in
                    HStack {
                        Circle()
                            .fill(dataPoint.color)
                            .frame(width: 12, height: 12)
                        
                        Text(dataPoint.category)
                            .font(.body)
                        
                        Spacer()
                        
                        Text(NumberFormatter.currency.string(from: NSNumber(value: dataPoint.amount)) ?? "R$ 0,00")
                            .font(.body)
                            .fontWeight(.medium)
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text(value)
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct EmptyChartView: View {
    let message: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "chart.pie")
                .font(.title)
                .foregroundColor(.secondary)
            
            Text(message)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(height: 150)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Extensions
extension NumberFormatter {
    static let currency: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter
    }()
}

#Preview {
    DashboardView()
        .environmentObject(ExpenseViewModel())
}
