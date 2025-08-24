// MARK: MedicineRow.swift
import SwiftUI

struct MedicineRow: View {
let med: Medicine

var body: some View {
HStack {
VStack(alignment: .leading, spacing: 4) {
Text(med.name).font(.headline)
Text("\(med.dosage) • Adet: \(med.quantity)")
.font(.subheadline)
.foregroundStyle(.secondary)
Text("SKT: " + med.expiryDate.formatted(date: .abbreviated, time: .omitted))
.font(.caption)
.foregroundStyle(colorForExpiry())
}
Spacer()
if med.quantity <= med.lowStockThreshold { LowStockBadge() }
}
}

private func colorForExpiry() -> Color {
let daysLeft = Calendar.current.dateComponents([.day], from: .now, to: med.expiryDate).day ?? 0
if daysLeft < 0 { return .red }
if daysLeft <= 30 { return .orange }
return .secondary
}
}

struct LowStockBadge: View {
var body: some View {
Text("Az Stok")
.font(.caption2)
.padding(.horizontal, 6).padding(.vertical, 4)
.background(.yellow.opacity(0.3))
.clipShape(Capsule())
}
}
