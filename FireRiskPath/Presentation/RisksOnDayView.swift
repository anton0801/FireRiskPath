import SwiftUI

struct RisksOnDayView: View {
    let date: Date
    @EnvironmentObject var riskStore: RiskStore
    
    var risksOnDay: [Risk] {
        riskStore.risks.filter { Calendar.current.isDate($0.date, inSameDayAs: date) }
    }
    
    var body: some View {
        List(risksOnDay) { risk in
            VStack(alignment: .leading) {
                Text(risk.title)
                    .font(.headline)
                Text(risk.outcome ?? "Pending")
                    .font(.subheadline)
            }
        }
        .navigationTitle(date.format())
    }
}

extension Date {
    func format() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: self)
    }
}

