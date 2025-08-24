// ------------------------------
// iOS MedicineTracker (SwiftUI + SwiftData)
// iOS 17+ için uygundur. Tek dosyalık starter proje.
// Xcode: File > New > Project > App (SwiftUI).
// Aşağıdaki dosyaları ilgili adlarla oluşturun.
// ------------------------------

// MARK: Medicine.swift
import Foundation
import SwiftData

@Model
final class Medicine {
@Attribute(.unique) var id: UUID
var name: String
var dosage: String
var quantity: Int
var expiryDate: Date
var notes: String?
var lowStockThreshold: Int
var createdAt: Date

init(id: UUID = UUID(), name: String, dosage: String, quantity: Int, expiryDate: Date, notes: String? = nil, lowStockThreshold: Int = 5, createdAt: Date = .now) {
self.id = id
self.name = name
self.dosage = dosage
self.quantity = quantity
self.expiryDate = expiryDate
self.notes = notes
self.lowStockThreshold = lowStockThreshold
self.createdAt = createdAt
}
}
