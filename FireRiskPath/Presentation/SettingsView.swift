import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var riskStore: RiskStore
    @State private var theme: String = "Dark"
    @State private var notificationsEnabled: Bool = false
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Appearance").foregroundColor(.orange)) {
                    Picker("Theme", selection: $theme) {
                        Text("Dark")
                        Text("Fire")
                    }
                }
                
                Section(header: Text("Notifications").foregroundColor(.orange)) {
                    Toggle("Enable Notifications (Risk today?)", isOn: $notificationsEnabled)
                }
                
                Section(header: Text("Data").foregroundColor(.orange)) {
                    Button("Reset Data") {
                        riskStore.risks = []
                        riskStore.save()
                    }
                    .foregroundColor(.red)
                }
                
                Section(header: Text("Info").foregroundColor(.orange)) {
//                    NavigationLink("Privacy Policy") {
//                        Text("Your data is stored locally using UserDefaults and never shared.")
//                    }
                    NavigationLink("About") {
                        Text("Fire Risk Path - Track your bold steps.\nVersion 1.0")
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
