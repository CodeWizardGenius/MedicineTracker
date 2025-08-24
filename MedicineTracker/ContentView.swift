import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: [SortDescriptor(\Medicine.expiryDate, order: .forward)])
    private var meds: [Medicine]

    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            Group {
                if meds.isEmpty { EmptyState() } else { medicineList }
            }
            .navigationTitle("İlaçlarım")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showingAdd = true }) {
                        Image(systemName: "plus.circle.fill")
                    }
                }
            }
            .sheet(isPresented: $showingAdd) { MedicineFormView() }
            .task { await NotificationManager.shared.requestAuthorization() }
        }
    }

    private var medicineList: some View {
        List {
            ForEach(meds) { med in
                NavigationLink(value: med) { MedicineRow(med: med) }
            }
            .onDelete(perform: delete)
        }
        .navigationDestination(for: Medicine.self) { med in
            MedicineDetailView(med: med)
        }
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets { context.delete(meds[index]) }
        try? context.save()
    }
}

struct EmptyState: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "pills.fill").font(.system(size: 56))
            Text("Henüz kayıt yok").font(.headline)
            Text("Sağ üstteki + ile ilaç ekleyin.")
                .font(.subheadline).foregroundStyle(.secondary)
        }.padding()
    }
}
