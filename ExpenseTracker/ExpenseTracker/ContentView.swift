//
//  ContentView.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import SwiftUI

struct ContentView: View {
    @StateObject private var expenseViewModel = ExpenseViewModel()
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            DashboardView()
                .environmentObject(expenseViewModel)
                .tabItem {
                    Image(systemName: "chart.pie.fill")
                    Text("Dashboard")
                }
                .tag(0)
            
            ExpenseListView()
                .environmentObject(expenseViewModel)
                .tabItem {
                    Image(systemName: "list.bullet")
                    Text("Despesas")
                }
                .tag(1)
            
            CategoriesView()
                .environmentObject(expenseViewModel)
                .tabItem {
                    Image(systemName: "folder.fill")
                    Text("Categorias")
                }
                .tag(2)
        }
        .accentColor(.blue)
    }
}

#Preview {
    ContentView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
