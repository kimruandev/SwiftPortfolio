// Swift Package Manager - Package.swift equivalent for project structure
// This would be the project configuration if using SPM

/*
// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ExpenseTracker",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "ExpenseTracker",
            targets: ["ExpenseTracker"]
        ),
    ],
    dependencies: [
        // No external dependencies - using only native iOS frameworks
    ],
    targets: [
        .target(
            name: "ExpenseTracker",
            dependencies: [],
            path: "ExpenseTracker",
            resources: [
                .process("Core Data/ExpenseTracker.xcdatamodeld")
            ]
        ),
        .testTarget(
            name: "ExpenseTrackerTests",
            dependencies: ["ExpenseTracker"]
        )
    ]
)
*/

// MARK: - Xcode Project Configuration Notes

/*
Project Settings:

1. Target Configuration:
   - iOS Deployment Target: 16.0
   - Swift Language Version: Swift 5
   - Bundle Identifier: com.minimaxagent.expensetracker

2. Frameworks to Link:
   - SwiftUI.framework
   - CoreData.framework
   - Charts.framework (iOS 16+)
   - Combine.framework

3. Build Settings:
   - Enable SwiftUI Previews
   - Enable Core Data Model Versioning
   - Enable App Sandbox (for Mac Catalyst)

4. Info.plist Keys:
   - CFBundleDisplayName: "Controle de Gastos"
   - CFBundleDevelopmentRegion: "pt_BR"
   - NSCoreDataModel: "ExpenseTracker"

5. Localization:
   - Base language: Portuguese (Brazil)
   - Supported languages: pt-BR, en

6. App Icon:
   - Design a modern financial app icon
   - Use blue/green color scheme
   - Include expense/chart symbolism

7. Launch Screen:
   - Simple branded launch screen
   - App icon with subtle animation
   - Consistent with app theme

8. Capabilities:
   - Core Data
   - Background App Refresh (for future notifications)
   - Document Export (for future PDF export)

9. Required Device Capabilities:
   - arm64 (modern devices only)
   - iOS 16.0+ for Charts framework

10. Privacy Usage Descriptions:
    - None required for current features
    - Future: Camera access for receipt scanning
    - Future: Notifications for expense reminders
*/
