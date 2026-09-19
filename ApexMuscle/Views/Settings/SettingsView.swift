import SwiftUI
import FirebaseAuth
struct SettingsView: View {
    
    @State private var notificationsOn = true
    @AppStorage("darkModeOn") private var darkModeOn = false
    @State private var isLoggedOut = false
    
    var body: some View {
        NavigationStack {
            
            List {
                
                Section("App Settings") {
                    
                    Toggle(isOn: $notificationsOn) {
                        HStack {
                            Image(systemName: "bell")
                            
                            Text("Notifications")
                        }
                    }
                    
                    Toggle(isOn: $darkModeOn) {
                        HStack {
                            Image(systemName: "moon")
                            
                            Text("Dark Mode")
                        }
                    }
                }
                
                Section("About") {
                    
                    NavigationLink {
                        AboutView()
                    } label: {
                        HStack {
                            Image(systemName: "info.circle")
                            
                            Text("About ApexMuscle")
                        }
                    }
                    
                    HStack {
                        Text("App Version")
                        
                        Spacer()
                        
                        Text("1.0")
                            .foregroundStyle(.secondary)
                    }
                }
                Section("Account") {

                    

                    Button("Logout") {

                        

                        do {

                            try Auth.auth().signOut()

                            isLoggedOut = true

                        } catch {

                            print("Logout failed")

                        }

                    }

                    .foregroundStyle(.red)

                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
