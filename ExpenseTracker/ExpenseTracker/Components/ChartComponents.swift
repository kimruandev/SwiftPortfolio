//
//  ChartComponents.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI
import Charts

// MARK: - Enhanced Pie Chart
struct ExpensePieChart: View {
    let data: [ChartDataPoint]
    @State private var selectedCategory: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Chart(data) { dataPoint in
                SectorMark(
                    angle: .value("Valor", dataPoint.amount),
                    innerRadius: .ratio(0.618),
                    angularInset: 2
                )
                .cornerRadius(6)
                .foregroundStyle(dataPoint.color.gradient)
                .opacity(selectedCategory == nil || selectedCategory == dataPoint.category ? 1.0 : 0.3)
            }
            .frame(height: 200)
            .chartAngleSelection { angle in
                if let angle = angle {
                    let index = Int((angle / (2 * .pi)) * Double(data.count))
                    if index < data.count {
                        selectedCategory = data[index].category
                    }
                } else {
                    selectedCategory = nil
                }
            }
            .animation(.easeInOut(duration: 0.3), value: selectedCategory)
            
            // Legenda interativa
            chartLegend
        }
    }
    
    private var chartLegend: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 8) {
            ForEach(data) { dataPoint in
                HStack(spacing: 8) {
                    Circle()
                        .fill(dataPoint.color)
                        .frame(width: 12, height: 12)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(dataPoint.category)
                            .font(.caption)
                            .fontWeight(.medium)
                            .lineLimit(1)
                        
                        Text(NumberFormatter.currency.string(from: NSNumber(value: dataPoint.amount)) ?? "R$ 0,00")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer(minLength: 0)
                }
                .padding(8)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(selectedCategory == dataPoint.category ? dataPoint.color.opacity(0.1) : Color.clear)
                )
                .onTapGesture {
                    selectedCategory = selectedCategory == dataPoint.category ? nil : dataPoint.category
                }
            }
        }
    }
}

// MARK: - Enhanced Bar Chart
struct ExpenseBarChart: View {
    let data: [DailyExpense]
    @State private var selectedDate: Date?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Chart(data) { dataPoint in
                BarMark(
                    x: .value("Data", dataPoint.date, unit: .day),
                    y: .value("Valor", dataPoint.amount)
                )
                .foregroundStyle(
                    selectedDate == dataPoint.date ?
                    Color.blue.gradient :
                    Color.blue.opacity(0.7).gradient
                )
                .cornerRadius(4)
            }
            .frame(height: 180)
            .chartXAxis {
                AxisMarks(values: .stride(by: .day)) { value in
                    if let date = value.as(Date.self) {
                        AxisValueLabel {
                            Text(date.formatted(.dateTime.day().month(.abbreviated)))
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        AxisGridLine()
                        AxisTick()
                    }
                }
            }
            .chartYAxis {
                AxisMarks { value in
                    AxisValueLabel {
                        if let doubleValue = value.as(Double.self) {
                            Text(formatCurrency(doubleValue, abbreviated: true))
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                    }
                    AxisGridLine()
                }
            }
            .chartPlotStyle { plotArea in
                plotArea
                    .background(Color(.systemGray6).opacity(0.3))
                    .cornerRadius(8)
            }
            .chartSelection { selection in
                if let date = selection as? Date {
                    selectedDate = date
                } else {
                    selectedDate = nil
                }
            }
            
            // Detalhes da seleção
            if let selectedDate = selectedDate,
               let selectedData = data.first(where: { Calendar.current.isDate($0.date, inSameDayAs: selectedDate) }) {
                selectionDetails(for: selectedData)
            }
        }
    }
    
    private func selectionDetails(for data: DailyExpense) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Data Selecionada")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text(data.date.formatted(.dateTime.weekday(.wide).day().month(.wide)))
                    .font(.body)
                    .fontWeight(.medium)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("Total Gasto")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text(NumberFormatter.currency.string(from: NSNumber(value: data.amount)) ?? "R$ 0,00")
                    .font(.body)
                    .fontWeight(.semibold)
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .animation(.easeInOut(duration: 0.3), value: selectedDate)
    }
    
    private func formatCurrency(_ value: Double, abbreviated: Bool = false) -> String {
        let formatter = NumberFormatter()
        
        if abbreviated && value >= 1000 {
            formatter.numberStyle = .decimal
            formatter.maximumFractionDigits = 0
            
            if value >= 1000000 {
                return "R$ \(formatter.string(from: NSNumber(value: value / 1000000)) ?? "0")M"
            } else {
                return "R$ \(formatter.string(from: NSNumber(value: value / 1000)) ?? "0")K"
            }
        } else {
            formatter.numberStyle = .currency
            formatter.locale = Locale(identifier: "pt_BR")
            formatter.maximumFractionDigits = 0
            return formatter.string(from: NSNumber(value: value)) ?? "R$ 0"
        }
    }
}

// MARK: - Line Chart for Trends
struct ExpenseTrendChart: View {
    let data: [DailyExpense]
    
    var body: some View {
        Chart(data) { dataPoint in
            LineMark(
                x: .value("Data", dataPoint.date),
                y: .value("Valor", dataPoint.amount)
            )
            .foregroundStyle(Color.blue.gradient)
            .lineStyle(StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))
            
            AreaMark(
                x: .value("Data", dataPoint.date),
                y: .value("Valor", dataPoint.amount)
            )
            .foregroundStyle(
                LinearGradient(
                    colors: [Color.blue.opacity(0.3), Color.blue.opacity(0.0)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            
            PointMark(
                x: .value("Data", dataPoint.date),
                y: .value("Valor", dataPoint.amount)
            )
            .foregroundStyle(Color.blue)
            .symbolSize(30)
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

// MARK: - Chart Card Container
struct ChartCard<Content: View>: View {
    let title: String
    let subtitle: String?
    let content: Content
    
    init(title: String, subtitle: String? = nil, @ViewBuilder content: () -> Content) {
        self.title = title
        self.subtitle = subtitle
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            content
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
    }
}
