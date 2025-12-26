import SwiftUI

struct RisksView: View {
    @EnvironmentObject var riskStore: RiskStore
    
    var body: some View {
        NavigationView {
            List {
                ForEach(riskStore.risks) { risk in
                    NavigationLink(destination: RiskDetailsView(risk: risk)) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(risk.title)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text(risk.date, style: .date)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Image(systemName: "flame.fill")
                                .foregroundColor(risk.riskLevel == "Low" ? .yellow : risk.riskLevel == "Medium" ? .orange : .red)
                            Text(risk.status)
                                .font(.caption)
                                .padding(5)
                                .background(risk.status == "Pending" ? Color.orange : Color.green)
                                .clipShape(Capsule())
                                .foregroundColor(.black)
                        }
                    }
                }
                .onDelete { indices in
                    riskStore.risks.remove(atOffsets: indices)
                    riskStore.save()
                }
            }
            .navigationTitle("Risks")
            .listStyle(InsetGroupedListStyle())
            .background(LinearGradient(gradient: Gradient(colors: [.black, .red.opacity(0.1)]), startPoint: .top, endPoint: .bottom))
        }
    }
}

#Preview {
    RisksView()
}
