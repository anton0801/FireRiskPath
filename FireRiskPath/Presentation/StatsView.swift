import SwiftUI

struct StatsView: View {
    @EnvironmentObject var riskStore: RiskStore
    
    var totalRisks: Int { riskStore.risks.count }
    var successfulRisks: Int { riskStore.risks.filter { $0.outcome == "Success" }.count }
    var failedRisks: Int { riskStore.risks.filter { $0.outcome == "Failure" }.count }
    var successRate: Double {
        let completed = successfulRisks + failedRisks
        return completed > 0 ? Double(successfulRisks) / Double(completed) * 100 : 0.0
    }
    
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Statistics").foregroundColor(.orange)) {
                    Text("Total Risks: \(totalRisks)")
                    Text("Successful Risks: \(successfulRisks)")
                    Text("Failed Risks: \(failedRisks)")
                    Text("Success Rate: \(successRate, specifier: "%.2f")%")
                }
                
                Section(header: Text("Risks by Category").foregroundColor(.orange)) {
                    ForEach(categories, id: \.self) { cat in
                        Text("\(cat): \(riskStore.risks.filter { $0.category == cat }.count)")
                    }
                }
                
                Section(header: Text("Streaks").foregroundColor(.orange)) {
                    Text("Current Courage Streak: \(calculateCurrentStreak(risks: riskStore.risks))")
                    Text("Longest Streak: \(calculateLongestStreak(risks: riskStore.risks))")
                    Text("Days Since Last Risk: \(daysSinceLastRisk(risks: riskStore.risks))")
                }
                
                Section(header: Text("Achievements").foregroundColor(.orange)) {
                    if totalRisks >= 1 {
                        HStack {
                            Image(systemName: "rosette")
                            Text("First Risk")
                        }
                    }
                    if riskStore.risks.contains(where: { $0.riskLevel == "High" }) {
                        HStack {
                            Image(systemName: "rosette")
                            Text("High Risk Taken")
                        }
                    }
                    if calculateLongestStreak(risks: riskStore.risks) >= 7 {
                        HStack {
                            Image(systemName: "rosette")
                            Text("7-Day Courage Streak")
                        }
                    }
                    if totalRisks >= 30 {
                        HStack {
                            Image(systemName: "rosette")
                            Text("30 Risks Logged")
                        }
                    }
                }
                
                Section(header: Text("Calendar").foregroundColor(.orange)) {
                    let groupedDates = riskStore.risks.map { Calendar.current.startOfDay(for: $0.date) }
                        .removingDuplicates()
                        .sorted(by: >)
                    ForEach(groupedDates, id: \.self) { date in
                        NavigationLink(destination: RisksOnDayView(date: date)) {
                            Text(date, style: .date)
                                .foregroundColor(.orange)
                        }
                    }
                }
            }
            .navigationTitle("Stats")
            .listStyle(InsetGroupedListStyle())
        }
    }
}

extension Array where Element: Hashable {
    func removingDuplicates() -> [Element] {
        var addedDict = [Element: Bool]()
        return filter { addedDict.updateValue(true, forKey: $0) == nil }
    }
}

#Preview {
    StatsView()
}
