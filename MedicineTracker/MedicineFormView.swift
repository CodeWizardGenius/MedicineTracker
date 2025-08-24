// MARK: MedicineFormView.swift
import SwiftUI
import SwiftData

struct MedicineFormView: View {
@Environment(\.dismiss) private var dismiss
@Environment(\.modelContext) private var context

var medicine: Medicine?

@State private var name: String = ""
@State private var dosage: String = ""
@State private var quantity: Int = 0
@State private var expiryDate: Date = .now
@State private var notes: String = ""
@State private var lowStockThreshold: Int = 5

var body: some View {
NavigationStack {
Form {
Section("İlaç Bilgileri") {
TextField("Adı (örn. Keppra)", text: $name)
TextField("Dozaj (örn. 500 mg)", text: $dosage)
Stepper("Adet: \(quantity)", value: $quantity, in: 0...500)
DatePicker("Son Kullanma", selection: $expiryDate, displayedComponents: .date)
Stepper("Düşük stok eşiği: \(lowStockThreshold)", value: $lowStockThreshold, in: 1...100)
TextField("Notlar", text: $notes, axis: .vertical)
}
}
.navigationTitle(medicine == nil ? "Yeni İlaç" : "İlacı Düzenle")
.toolbar {
ToolbarItem(placement: .cancellationAction) { Button("İptal") { dismiss() } }
ToolbarItem(placement: .confirmationAction) { Button("Kaydet", action: save) }
}
.onAppear { fillIfEditing() }
}
}

private func fillIfEditing() {
guard let m = medicine else { return }
name = m.name; dosage = m.dosage; quantity = m.quantity
expiryDate = m.expiryDate; notes = m.notes ?? ""; lowStockThreshold = m.lowStockThreshold
}

private func save() {
let isNew = (medicine == nil)
let target = medicine ?? Medicine(name: name, dosage: dosage, quantity: quantity, expiryDate: expiryDate, notes: notes.isEmpty ? nil : notes, lowStockThreshold: lowStockThreshold)
target.name = name
target.dosage = dosage
target.quantity = quantity
target.expiryDate = expiryDate
target.notes = notes.isEmpty ? nil : notes
target.lowStockThreshold = lowStockThreshold

if isNew { context.insert(target) }
try? context.save()

NotificationManager.shared.scheduleExpiryReminders(for: target)
dismiss()
}
}
