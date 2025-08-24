// MARK: NotificationManager.swift
import UserNotifications

@MainActor
final class NotificationManager: ObservableObject {
static let shared = NotificationManager()
private init() {}

func requestAuthorization() async {
do {
let granted = try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound])
print("Notifications granted: \(granted)")
} catch {
print("Notification auth error: \(error)")
}
}

func scheduleExpiryReminders(for med: Medicine) {
// 30 gün, 7 gün, 1 gün kala uyarı
let days: [Int] = [30, 7, 1]
for d in days {
let triggerDate = Calendar.current.date(byAdding: .day, value: -d, to: med.expiryDate) ?? med.expiryDate
guard triggerDate > Date() else { continue }
schedule(
id: "exp-\(med.id.uuidString)-\(d)",
title: "Son kullanma yaklaşıyor",
body: "\(med.name) (\(med.dosage)) SKT: \(formatted(med.expiryDate)). \(d) gün kaldı.",
date: triggerDate
)
}
}

func scheduleLowStockReminder(for med: Medicine) {
// Hemen bir hatırlatma (tekrarsız) — kritik stok altına inince çağır
schedule(
id: "stock-\(med.id.uuidString)-\(UUID().uuidString)",
title: "İlaç stoğu azaldı",
body: "\(med.name) için stok \(med.quantity) adet. Yenileme zamanı.",
date: Date().addingTimeInterval(3) // 3 sn sonra
)
}

private func schedule(id: String, title: String, body: String, date: Date) {
let content = UNMutableNotificationContent()
content.title = title
content.body = body
content.sound = .default

var components = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: date)
if components.hour == nil { components.hour = 10 } // varsayılan 10:00
if components.minute == nil { components.minute = 0 }

let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
let req = UNNotificationRequest(identifier: id, content: content, trigger: trigger)
UNUserNotificationCenter.current().add(req)
}

private func formatted(_ date: Date) -> String {
let df = DateFormatter()
df.dateStyle = .medium
return df.string(from: date)
}
}
