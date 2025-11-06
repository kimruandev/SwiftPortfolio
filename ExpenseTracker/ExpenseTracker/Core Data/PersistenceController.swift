//
//  PersistenceController.swift
//  ExpenseTracker
//
//  Created by MiniMax Agent on 2025-10-06
//

import CoreData
import Foundation
import Combine

class PersistenceController: ObservableObject {
    var objectWillChange: ObservableObjectPublisher
    
    static let shared = PersistenceController()
    
    static var preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext
        
        // Criar categorias de exemplo
        let alimentacao = Category(context: viewContext)
        alimentacao.id = UUID()
        alimentacao.name = "Alimentação"
        alimentacao.icon = "fork.knife"
        alimentacao.color = "orange"
        
        let transporte = Category(context: viewContext)
        transporte.id = UUID()
        transporte.name = "Transporte"
        transporte.icon = "car.fill"
        transporte.color = "blue"
        
        let lazer = Category(context: viewContext)
        lazer.id = UUID()
        lazer.name = "Lazer"
        lazer.icon = "gamecontroller.fill"
        lazer.color = "purple"
        
        // Criar despesas de exemplo
        let expense1 = Expense(context: viewContext)
        expense1.id = UUID()
        expense1.title = "Almoço"
        expense1.amount = 25.50
        expense1.date = Date()
        expense1.notes = "Restaurante do centro"
        expense1.category = alimentacao
        
        let expense2 = Expense(context: viewContext)
        expense2.id = UUID()
        expense2.title = "Uber"
        expense2.amount = 15.20
        expense2.date = Calendar.current.date(byAdding: .day, value: -1, to: Date())!
        expense2.notes = "Casa para trabalho"
        expense2.category = transporte
        
        do {
            try viewContext.save()
        } catch {
            let nsError = error as NSError
            fatalError("Erro ao salvar preview: \(nsError), \(nsError.userInfo)")
        }
        return result
    }()
    
    let container: NSPersistentContainer
    
    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "ExpenseTracker")
        
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Erro ao carregar Core Data: \(error), \(error.userInfo)")
            }
        }
        
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
    
    func save() {
        let context = container.viewContext
        
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nsError = error as NSError
                fatalError("Erro ao salvar: \(nsError), \(nsError.userInfo)")
            }
        }
    }
}
