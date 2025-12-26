import SwiftUI

struct AddRiskView: View {
    @EnvironmentObject var riskStore: RiskStore
    @Environment(\.presentationMode) var presentationMode
    
    @State private var title: String = ""
    @State private var category: String = categories[0]
    @State private var date: Date = Date()
    @State private var riskLevel: String = riskLevels[0]
    @State private var notes: String = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Risk Details").foregroundColor(.orange)) {
                    TextField("Risk Title", text: $title)
                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { Text($0) }
                    }
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                    Picker("Risk Level", selection: $riskLevel) {
                        ForEach(riskLevels, id: \.self) { riskLevel in
                            HStack {
                                Text(riskLevel)
                                Image(systemName: "flame.fill")
                                    .foregroundColor(riskLevel == "Low" ? .yellow : riskLevel == "Medium" ? .orange : .red)
                            }
                            .tag(riskLevel)
                        }
                    }
                    TextEditor(text: $notes)
                        .frame(minHeight: 100)
                }
            }
            .navigationTitle("Add New Risk")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(.orange)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let newRisk = Risk(title: title, category: category, date: date, riskLevel: riskLevel, notes: notes, status: "Pending", outcome: nil, learn: nil)
                        riskStore.risks.append(newRisk)
                        riskStore.save()
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(.orange)
                }
            }
            .background(LinearGradient(gradient: Gradient(colors: [.black, .red.opacity(0.1)]), startPoint: .top, endPoint: .bottom))
        }
    }
}

#Preview {
    AddRiskView()
}
