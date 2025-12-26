import SwiftUI

struct RiskDetailsView: View {
    @EnvironmentObject var riskStore: RiskStore
    let risk: Risk
    @State private var showingOutcomeReview = false
    @State private var selectedOutcome: String = ""
    @State private var learn: String = ""
    
    var body: some View {
        Form {
            Section(header: Text("Details").foregroundColor(.orange)) {
                Text("Title: \(risk.title)")
                Text("Category: \(risk.category)")
                Text("Risk Level: \(risk.riskLevel)")
                Text("Date: \(risk.date, style: .date)")
                Text("Notes: \(risk.notes)")
            }
            
            if risk.status == "Pending" {
                Section(header: Text("Set Outcome").foregroundColor(.orange)) {
                    Button("Success") {
                        selectedOutcome = "Success"
                        showingOutcomeReview = true
                    }
                    .foregroundColor(.green)
                    Button("Neutral") {
                        selectedOutcome = "Neutral"
                        showingOutcomeReview = true
                    }
                    .foregroundColor(.yellow)
                    Button("Failure") {
                        selectedOutcome = "Failure"
                        showingOutcomeReview = true
                    }
                    .foregroundColor(.red)
                }
            } else {
                Section(header: Text("Outcome").foregroundColor(.orange)) {
                    Text("Outcome: \(risk.outcome ?? "N/A")")
                    Text("What you learned: \(risk.learn ?? "N/A")")
                }
            }
        }
        .navigationTitle("Risk Details")
        .sheet(isPresented: $showingOutcomeReview) {
            OutcomeReviewView(outcome: $selectedOutcome, learn: $learn) {
                if let index = riskStore.risks.firstIndex(where: { $0.id == risk.id }) {
                    riskStore.risks[index].status = "Completed"
                    riskStore.risks[index].outcome = selectedOutcome
                    riskStore.risks[index].learn = learn
                    riskStore.save()
                    showingOutcomeReview = false
                }
            }
        }
    }
}
