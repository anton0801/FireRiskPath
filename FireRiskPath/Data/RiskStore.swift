import Foundation

class RiskStore: ObservableObject {
    @Published var risks: [Risk] = []
    
    init() {
        load()
    }
    
    func save() {
        if let data = try? JSONEncoder().encode(risks) {
            UserDefaults.standard.set(data, forKey: "risks")
        }
    }
    
    func load() {
        if let data = UserDefaults.standard.data(forKey: "risks"),
           let loaded = try? JSONDecoder().decode([Risk].self, from: data) {
            risks = loaded
        }
    }
}

func calculateCurrentStreak(risks: [Risk]) -> Int {
    let calendar = Calendar.current
    let sorted = risks.sorted { $0.date > $1.date }
    let uniqueDays = Set(sorted.map { calendar.startOfDay(for: $0.date) })
    
    var currentDate = calendar.startOfDay(for: Date())
    var streak = 0
    
    while uniqueDays.contains(currentDate) {
        streak += 1
        if let previous = calendar.date(byAdding: .day, value: -1, to: currentDate) {
            currentDate = previous
        } else {
            break
        }
    }
    
    return streak
}

func calculateLongestStreak(risks: [Risk]) -> Int {
    let calendar = Calendar.current
    let sortedDates = risks.map { calendar.startOfDay(for: $0.date) }.sorted()
    let uniqueSorted = Array(Set(sortedDates)).sorted()
    
    guard !uniqueSorted.isEmpty else { return 0 }
    
    var maxStreak = 1
    var currentStreak = 1
    
    for i in 1..<uniqueSorted.count {
        if calendar.date(byAdding: .day, value: 1, to: uniqueSorted[i-1]) == uniqueSorted[i] {
            currentStreak += 1
        } else {
            maxStreak = max(maxStreak, currentStreak)
            currentStreak = 1
        }
    }
    maxStreak = max(maxStreak, currentStreak)
    
    return maxStreak
}

func daysSinceLastRisk(risks: [Risk]) -> Int {
    guard let lastDate = risks.max(by: { $0.date < $1.date })?.date else { return 0 }
    let calendar = Calendar.current
    let components = calendar.dateComponents([.day], from: lastDate, to: Date())
    return components.day ?? 0
}
