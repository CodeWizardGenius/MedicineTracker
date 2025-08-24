// MARK: MedicineDetailView.swift
import SwiftUI
import SwiftData

struct MedicineDetailView: View {
@Environment(\.modelContext) private var context
@Environment(\.dismiss) private var dismiss

@State var med: Medicine
@State private var showEdit = false

var body: some View {
Form {
Section("Bilgi") {
LabeledContent("Ad", value: med.name)
LabeledContent("Dozaj", value: med.dosage)
LabeledContent("Adet", value: String(med.quantity))
LabeledContent("SKT", value: med.expiryDate.formatted(date: .long, time: .omitted))
if let n = med.notes, !n.isEmpty { LabeledContent("Not", value: n) }
LabeledContent("Düşük stok eşiği", value: String(med.lowStockThreshold))
}

Section("Stok İşlemleri") {
HStack {
Button("1 Eksilt") { changeQuantity(-1) }
Spacer()
Button("1 Ekle") { changeQuantity(1) }
}
}
}
.navigationTitle(med.name)
.toolbar {
ToolbarItem(placement: .topBarTrailing) { Button("Düzenle") { showEdit = true } }
}
.sheet(isPresented: $showEdit) { MedicineFormView(medicine: med) }
}

private func changeQuantity(_ delta: Int) {
let newVal = max(0, med.quantity + delta)
med.quantity = newVal
try? context.save()

if newVal <= med.lowStockThreshold {
NotificationManager.shared.scheduleLowStockReminder(for: med)
}
}
}
