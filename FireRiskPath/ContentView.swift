import SwiftUI

struct ContentView: View {
    @EnvironmentObject var riskStore: RiskStore
    
    var body: some View {
        ZStack {
            TabView {
                PathView()
                    .tabItem {
                        Label("Path", systemImage: "flame.fill")
                    }
                
                RisksView()
                    .tabItem {
                        Label("Risks", systemImage: "list.bullet")
                    }
                
                StatsView()
                    .tabItem {
                        Label("Stats", systemImage: "chart.bar")
                    }
                
                SettingsView()
                    .tabItem {
                        Label("Settings", systemImage: "gear")
                    }
            }
            .accentColor(.orange)
            
            FloatingAddButton()
        }
    }
}

#Preview {
    WrapperViewContent()
}

struct WrapperViewContent: View {
    @StateObject private var riskStore = RiskStore()
    @State private var showSplash = true
    @State private var showOnboarding = !UserDefaults.standard.bool(forKey: "onboarded")
    
    var body: some View {
        ZStack {
            if showSplash {
                SplashView(showSplash: $showSplash)
            } else if showOnboarding {
                OnboardingView(showOnboarding: $showOnboarding)
                    .environmentObject(riskStore)
            } else {
                ContentView()
                    .environmentObject(riskStore)
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct FloatingAddButton: View {
    @State private var showingAdd = false
    
    var body: some View {
        VStack {
            Spacer()
            HStack {
                Spacer()
                Button(action: { showingAdd = true }) {
                    Image(systemName: "plus")
                        .font(.title.bold())
                        .padding(20)
                        .background(LinearGradient(gradient: Gradient(colors: [.orange, .red]), startPoint: .topLeading, endPoint: .bottomTrailing))
                        .clipShape(Circle())
                        .shadow(color: .orange.opacity(0.5), radius: 10, x: 0, y: 5)
                        .foregroundColor(.black)
                }
                .sheet(isPresented: $showingAdd) {
                    AddRiskView()
                }
                Spacer()
            }
            .padding(.bottom, 60) // Above tab bar
        }
    }
}
