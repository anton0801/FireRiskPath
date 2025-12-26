import SwiftUI

struct OutcomeReviewView: View {
    @Binding var outcome: String
    @Binding var learn: String
    let onSave: () -> Void
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    Text("How did it turn out?")
                        .font(.headline)
                    Text(outcome)
                        .font(.title)
                        .foregroundColor(.orange)
                    
                    TextField("What did you learn?", text: $learn)
                }
            }
            .navigationTitle("Outcome Review")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save Outcome") {
                        onSave()
                    }
                    .foregroundColor(.orange)
                }
            }
        }
    }
}

