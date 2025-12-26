import SwiftUI

struct SplashView: View {
    @Binding var showSplash: Bool
    @State private var scale: CGFloat = 1.0
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.black, .red.opacity(0.5)]), startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack {
                Image(systemName: "flame.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.orange)
                    .scaleEffect(scale)
                
                Text("Fire Risk Path")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
            }
        }
        .onAppear {
            withAnimation(Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                scale = 1.2
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation {
                    showSplash = false
                }
            }
        }
    }
}

struct OnboardingView: View {
    @Binding var showOnboarding: Bool
    
    var body: some View {
        TabView {
            OnboardingPage(title: "Track your risky decisions", icon: "figure.walk.circle")
                .tag(0)
            OnboardingPage(title: "See outcomes and learn", icon: "arrow.branch")
                .tag(1)
            OnboardingPage(title: "Build your courage streak", icon: "chart.line.uptrend.xyaxis")
                .tag(2)
        }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
        .background(LinearGradient(gradient: Gradient(colors: [.black, .red.opacity(0.3)]), startPoint: .top, endPoint: .bottom))
        .overlay(
            HStack {
                Button("Skip") {
                    completeOnboarding()
                }
                .foregroundColor(.orange)
                
                Spacer()
                
                Button("Start") {
                    completeOnboarding()
                }
                .padding()
                .background(Color.orange)
                .clipShape(Capsule())
                .foregroundColor(.black)
            }
            .padding(),
            alignment: .bottom
        )
    }
    
    private func completeOnboarding() {
        showOnboarding = false
        UserDefaults.standard.set(true, forKey: "onboarded")
    }
}

struct OnboardingPage: View {
    let title: String
    let icon: String
    
    var body: some View {
        VStack {
            Image(systemName: icon)
                .font(.system(size: 80))
                .foregroundColor(.orange)
                .padding()
            
            Text(title)
                .font(.title)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding()
        }
    }
}
