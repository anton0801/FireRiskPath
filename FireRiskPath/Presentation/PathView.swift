import SwiftUI

struct PathView: View {
    @EnvironmentObject var riskStore: RiskStore
    
    let motivationalPhrases = [
        "Fortune favors the bold",
        "Every risk leaves a mark"
    ]
    
    var motivationalPhrase: String {
        motivationalPhrases.randomElement() ?? ""
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    Text("Your Risk Path")
                        .font(.largeTitle.bold())
                        .foregroundColor(.orange)
                    
                    Text(motivationalPhrase)
                        .font(.subheadline.italic())
                        .foregroundColor(.white.opacity(0.8))
                    
                    GeometryReader { geo in
                        ZStack {
                            Path { path in
                                path.move(to: CGPoint(x: geo.size.width / 2, y: 0))
                                path.addLine(to: CGPoint(x: geo.size.width / 2, y: geo.size.height))
                            }
                            .stroke(LinearGradient(gradient: Gradient(colors: [.orange, .red]), startPoint: .top, endPoint: .bottom), style: StrokeStyle(lineWidth: 5, dash: [5]))
                            
                            let sortedRisks = riskStore.risks.sorted { $0.date < $1.date }
                            ForEach(sortedRisks.indices, id: \.self) { index in
                                let y = geo.size.height * CGFloat(index + 1) / CGFloat(sortedRisks.count + 1)
                                Circle()
                                    .fill(Color.red)
                                    .frame(width: index == sortedRisks.count - 1 ? 20 : 10, height: index == sortedRisks.count - 1 ? 20 : 10)
                                    .position(x: geo.size.width / 2, y: y)
                                    .shadow(color: .orange, radius: index == sortedRisks.count - 1 ? 5 : 2)
                            }
                        }
                    }
                    .frame(height: 300)
                    .background(Color.black.opacity(0.5))
                    .cornerRadius(20)
                    .shadow(radius: 5)
                    .padding()
                    
                    HStack(spacing: 10) {
                        StatCard(title: "Total Risks Taken", value: "\(riskStore.risks.count)")
                        StatCard(title: "Current Courage Streak", value: "\(calculateCurrentStreak(risks: riskStore.risks))")
                        StatCard(title: "Last Risk Outcome", value: riskStore.risks.sorted { $0.date > $1.date }.first?.outcome ?? "N/A")
                    }
                    .padding()
                }
                .padding()
            }
            .background(LinearGradient(gradient: Gradient(colors: [.black, .red.opacity(0.2)]), startPoint: .top, endPoint: .bottom))
            .navigationBarHidden(true)
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack {
            Text(title)
                .font(.caption)
                .foregroundColor(.white.opacity(0.7))
            Text(value)
                .font(.title.bold())
                .foregroundColor(.orange)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.black.opacity(0.8))
        .cornerRadius(10)
        .shadow(radius: 5)
    }
}

#Preview {
    PathView()
}
