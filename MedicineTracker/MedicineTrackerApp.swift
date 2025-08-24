// MARK: MedicineTrackerApp.swift (App giriş dosyası)
import SwiftUI
import SwiftData

@main
struct MedicineTrackerApp: App {
var body: some Scene {
WindowGroup {
ContentView()
}
.modelContainer(for: Medicine.self)
}
}
